#!/usr/bin/env python3
# Frontier scorer. Derived from third-party MIT-licensed code.
# Copyright (c) 2026 AgriciDaniel (AI Marketing Hub). MIT License; this notice is retained per its terms.
# Local changes: SCOPE_ROOT = cwd (run from the scope root) instead of the script's
# parent.parent — the installed script lives in the plugin directory, not in any scope —
# and fail fast when ./wiki is missing (was: silent empty result).
# re:Harmoniz Phase B 표적 선정용 (EVOLUTION.md §4 Phase B). 스코프 디렉토리에서 실행 — wiki/만 읽는 read-only.
"""boundary-score.py — boundary-first frontier scorer.

Reads `./wiki/**/*.md` under the current working directory (the research-scope
root), builds a wikilink graph, and emits per-page boundary scores to stdout
(text) or as JSON for tooling.

boundary_score(p) = (out_degree(p) - in_degree(p)) * recency_weight(p)

- out_degree(p): count of distinct wikilinks in p that resolve to a
  scoreable page (scoreable = non-meta, non-excluded).
- in_degree(p):  count of distinct scoreable pages that link to p.
- recency_weight(p): exp(-days_since_updated / RECENCY_HALFLIFE_DAYS).
  No floor; very old pages approach zero weight, which is the intended
  semantic of "frontier" (recently-touched and outward-pointing).

High score = the page points at many things, is pointed at by few, and
has been touched recently. That is a frontier page. Low or
negative score = hub / integrated page.

Safe to run standalone (reads wiki/ only; never writes).

This script is intentionally stdout-only. There is no `--report PATH`
equivalent because the helper is small enough to pipe directly
(`./scripts/boundary-score.py --json | jq ...`) and keeping it read-only
removes a write-path attack surface.

Usage:
  boundary-score.py                         # top-10 frontier, text
  boundary-score.py --top N                 # top N frontier
  boundary-score.py --json                  # JSON output
  boundary-score.py --page PATH             # score for a single page
  boundary-score.py --serves D1             # frontier inside one declared decision
  boundary-score.py --include-score-zero    # include pages with score=0
  boundary-score.py --include-terminal      # include deprecated/pruned pages

Exit codes:
  0  success
  2  usage error
"""

import argparse
import json
import math
import re
import sys
from datetime import date, datetime, timezone
from pathlib import Path

SCOPE_ROOT = Path.cwd()  # the research-scope root
WIKI_DIR = SCOPE_ROOT / "wiki"

# §3 statuses whose nodes have left the graph. They stay *scoreable* (a live
# node's link to one is still a real out-edge) but they leave the ranking:
# a prune bumps `updated`, so a just-cut branch would otherwise sit at
# recency_weight 1.0 — the top of the frontier the cut removed it from.
TERMINAL_STATUSES = frozenset({"deprecated", "pruned"})

# Aligned with EVOLUTION.md §1 (anatomy) and §2 (type enum). The protocol's
# only non-evolving aux files are index/hot/log/overview and the meta/ tree.
# `experiment` nodes (§2, §12) are pre-registration design records and
# `deliverable` nodes (§14) are living answers, targeted through their crux
# table rather than the graph — excluded so they never skew a claim's score.
EXCLUDE_TYPES = {"meta", "experiment", "deliverable"}
EXCLUDE_FILENAMES = {"index.md", "log.md", "hot.md", "overview.md"}
EXCLUDE_PATH_PREFIXES = ("wiki/meta/",)

RECENCY_HALFLIFE_DAYS = 30.0
# No recency floor: a truly stale page should NOT dominate the frontier
# ranking, even if its out-degree is high. The exponential decay takes
# weight toward zero for year-old pages, which is the intended semantic
# of "frontier" (recently-touched and outward-pointing).
DEFAULT_TOP = 10
MAX_BODY_BYTES = 256 * 1024
# CommonMark-ish fence tracking: opening fence records (char, length);
# a closing fence must use the SAME char with SAME-OR-LONGER run length.
# Tilde fences (~~~) are supported alongside backtick fences (```). Indented
# code blocks (4+ spaces) are NOT filtered; indented bullets commonly contain
# wikilinks and should count as edges.

FRONTMATTER_RE = re.compile(r"^---\n(.*?)\n---\n", re.DOTALL)
TYPE_RE = re.compile(r"^type:\s*(\S+)", re.MULTILINE)
UPDATED_RE = re.compile(r"^updated:\s*([0-9]{4}-[0-9]{2}-[0-9]{2})", re.MULTILINE)
CREATED_RE = re.compile(r"^created:\s*([0-9]{4}-[0-9]{2}-[0-9]{2})", re.MULTILINE)
TITLE_RE = re.compile(r'^title:\s*"?([^"\n]+?)"?\s*$', re.MULTILINE)
# Evolution-mechanic keys exposed per --json row (EVOLUTION.md §13: pushing
# reads these to spot claims stuck short of an evidence gate without
# re-reading node files).
STATUS_RE = re.compile(r"^status:\s*(\S+)", re.MULTILINE)
GENERATION_RE = re.compile(r"^generation:\s*(\d+)", re.MULTILINE)
CHALLENGES_RE = re.compile(r"^challenges_survived:\s*(\d+)", re.MULTILINE)
# [ \t]* not \s* — \s would swallow the newline and misread a block list's
# first `- item` line as an inline value.
SOURCES_KEY_RE = re.compile(r"^sources:[ \t]*(.*)$", re.MULTILINE)
# §2 `serves:` — the declared decision(s) a node bears on (§10). Exposed per row
# and usable as a filter, so Phase B can ask for the frontier *inside* one
# decision instead of across the whole scope.
SERVES_KEY_RE = re.compile(r"^serves:[ \t]*(.*)$", re.MULTILINE)
# Wikilinks: [[Target]] or [[Target|Alias]] or [[Target#Heading]]
WIKILINK_RE = re.compile(r"\[\[([^\]|#]+)(?:#[^\]|]+)?(?:\|[^\]]+)?\]\]")

EXIT_OK = 0
EXIT_USAGE = 2


def log(msg: str) -> None:
    print(msg, file=sys.stderr)


def _strip_comment(s: str) -> str:
    """`s` without a YAML trailing comment — the same reading as wiki-lint.py's."""
    if s[:1] in ('"', "'", "["):
        return re.sub(r"""^("[^"]*"|'[^']*'|\[.*\])\s+#.*$""", r"\1", s)
    return re.sub(r"(^|\s+)#.*$", "", s)


def count_sources(fm_raw: str) -> int:
    """Number of entries under the `sources:` frontmatter key — inline
    (`sources: ["[[a]]", "[[b]]"]`) or block (`- "[[a]]"` lines)."""
    m = SOURCES_KEY_RE.search(fm_raw)
    if not m:
        return 0
    inline = _strip_comment(m.group(1).strip())
    if inline:
        if inline.startswith("["):
            inner = inline.strip("[]").strip()
            if not inner:
                return 0
            return len([p for p in inner.split(",") if p.strip()])
        return 1  # single scalar value
    count = 0
    for line in fm_raw[m.end():].splitlines():
        if re.match(r"^\s*-\s+\S", line):
            count += 1
        elif line.strip() == "":
            continue
        else:
            break
    return count


def parse_list_key(fm_raw: str, key_re: re.Pattern) -> list[str]:
    """Values under a frontmatter list key — inline (`k: ["a", "b"]`) or block
    (`- a` lines). Same shape handling as count_sources, but returns the entries."""
    m = key_re.search(fm_raw)
    if not m:
        return []
    inline = _strip_comment(m.group(1).strip())
    if inline:
        if inline.startswith("["):
            inner = inline.strip("[]").strip()
            if not inner:
                return []
            return [
                p.strip().strip("\"'")
                for p in inner.split(",")
                if p.strip().strip("\"'")
            ]
        # A bare scalar, or a bare comma-separated list (`serves: D1, D2`), which
        # wiki-lint.py's parse_list_entries also splits on the comma. The two
        # scripts read the same key, so a disagreement here is silent: the linter
        # would call the node bound while it dropped out of every `--serves`
        # frontier — including the frontiers of the decisions it names.
        return [
            p.strip().strip("\"'")
            for p in inline.split(",")
            if p.strip().strip("\"'")
        ]
    entries: list[str] = []
    for line in fm_raw[m.end():].splitlines():
        dm = re.match(r"^\s*-\s+(\S.*)$", line)
        if dm:
            entries.append(_strip_comment(dm.group(1).strip()).strip("\"'"))
        elif line.strip() == "":
            continue
        else:
            break
    return entries


def parse_frontmatter(text: str) -> tuple[dict, str]:
    m = FRONTMATTER_RE.match(text)
    if not m:
        return {}, text
    fm_raw = m.group(1)
    body = text[m.end():]
    fm: dict = {}
    for key, regex in (("type", TYPE_RE), ("updated", UPDATED_RE),
                       ("created", CREATED_RE), ("title", TITLE_RE),
                       ("status", STATUS_RE)):
        tm = regex.search(fm_raw)
        if tm:
            fm[key] = tm.group(1).strip().strip('"').strip("'")
    for key, regex in (("generation", GENERATION_RE),
                       ("challenges_survived", CHALLENGES_RE)):
        tm = regex.search(fm_raw)
        if tm:
            fm[key] = int(tm.group(1))
    fm["sources_count"] = count_sources(fm_raw)
    fm["serves"] = parse_list_key(fm_raw, SERVES_KEY_RE)
    return fm, body


def included(path: Path, fm: dict) -> bool:
    if path.is_symlink():
        return False
    try:
        resolved = path.resolve(strict=True)
        resolved.relative_to(SCOPE_ROOT.resolve())
    except (OSError, ValueError):
        return False
    rel = path.relative_to(SCOPE_ROOT).as_posix()
    if path.name in EXCLUDE_FILENAMES:
        return False
    for prefix in EXCLUDE_PATH_PREFIXES:
        if rel.startswith(prefix):
            return False
    if fm.get("type") in EXCLUDE_TYPES:
        return False
    return True


def days_since(date_str: str | None) -> float:
    """Return days since the given YYYY-MM-DD string, or a large sentinel if missing."""
    if not date_str:
        return 10_000.0
    try:
        d = date.fromisoformat(date_str)
    except ValueError:
        return 10_000.0
    delta = (date.today() - d).days
    return max(0.0, float(delta))


def recency_weight(days: float,
                   halflife: float = RECENCY_HALFLIFE_DAYS) -> float:
    return math.exp(-days / halflife)


_FENCE_RE = re.compile(r"^(\s*)(`{3,}|~{3,})")


def extract_wikilinks(body: str) -> set[str]:
    """Extract unique link targets (without alias or heading suffix) from the body.

    Skips wikilinks inside fenced code blocks so documentation examples
    (including in this repo's own skill files) do not pollute the graph.

    Fence handling: backtick AND tilde fences, with length tracking per
    CommonMark: the opening run sets (char, min_len); the closing line
    must use the SAME char with a run of SAME-OR-LONGER length. Indented
    code blocks (4+ spaces) are intentionally NOT filtered — indented
    bullets often contain wikilinks.
    """
    cleaned: list[str] = []
    fence_char: str | None = None
    fence_len: int = 0
    for line in body.splitlines():
        m = _FENCE_RE.match(line)
        if m:
            char = m.group(2)[0]
            length = len(m.group(2))
            if fence_char is None:
                fence_char = char
                fence_len = length
                continue
            if char == fence_char and length >= fence_len:
                fence_char = None
                fence_len = 0
                continue
        if fence_char is not None:
            continue
        cleaned.append(line)
    scan = "\n".join(cleaned)
    results: set[str] = set()
    for m in WIKILINK_RE.finditer(scan):
        raw = m.group(1).strip()
        # Folder-qualified links like [[notes/Foo]] resolve to Foo.md by stem.
        # This matches common wikilink behavior for unique filenames.
        stem = raw.rsplit("/", 1)[-1]
        if stem:
            results.add(stem)
    return results


def collect_pages() -> dict[str, dict]:
    """Scan wiki/, return {title_key: {path, title, body, fm}} for scoreable pages.

    `title_key` is the filename stem, which is what wikilinks resolve
    to by default. Filenames must be unique across the scope; wiki-lint's
    `duplicate_stems` check flags violations. If two share a stem here, the
    lexicographically-last path silently wins (last write to the dict).
    """
    pages: dict[str, dict] = {}
    if not WIKI_DIR.is_dir():
        return pages
    for md in sorted(WIKI_DIR.rglob("*.md")):
        try:
            text = md.read_text(encoding="utf-8")
        except (OSError, UnicodeDecodeError):
            continue
        if len(text.encode("utf-8")) > MAX_BODY_BYTES:
            continue
        fm, body = parse_frontmatter(text)
        if not included(md, fm):
            continue
        title_key = md.stem  # wikilinks are filename-based
        pages[title_key] = {
            "path": md.relative_to(SCOPE_ROOT).as_posix(),
            "title": fm.get("title", title_key),
            "body": body,
            "fm": fm,
        }
    return pages


def build_graph(pages: dict[str, dict]) -> tuple[dict[str, set[str]], dict[str, set[str]]]:
    """Return (out_edges, in_edges) where each maps title_key -> set(title_key).

    Only edges whose target is a known scoreable page are counted. Self-loops
    are ignored.
    """
    out_edges: dict[str, set[str]] = {k: set() for k in pages}
    in_edges: dict[str, set[str]] = {k: set() for k in pages}
    for src, entry in pages.items():
        links = extract_wikilinks(entry["body"])
        for target in links:
            if target == src:
                continue
            if target in pages:
                out_edges[src].add(target)
                in_edges[target].add(src)
    return out_edges, in_edges


def score_page(title_key: str,
               pages: dict[str, dict],
               out_edges: dict[str, set[str]],
               in_edges: dict[str, set[str]]) -> dict:
    entry = pages[title_key]
    fm = entry["fm"]
    out_deg = len(out_edges.get(title_key, set()))
    in_deg = len(in_edges.get(title_key, set()))
    date_str = fm.get("updated") or fm.get("created")
    days = days_since(date_str)
    rw = recency_weight(days)
    score = (out_deg - in_deg) * rw
    return {
        "title": entry["title"],
        "title_key": title_key,
        "path": entry["path"],
        "out_degree": out_deg,
        "in_degree": in_deg,
        "age_days": days,
        "recency_weight": round(rw, 4),
        "score": round(score, 4),
        # evolution-mechanic surface for pushing (§13): null when absent
        "status": fm.get("status"),
        "generation": fm.get("generation"),
        "challenges_survived": fm.get("challenges_survived"),
        "sources_count": fm.get("sources_count", 0),
        # §2 goal binding: which declared decision(s) this node bears on
        "serves": fm.get("serves", []),
    }


def run(top: int, want_json: bool, include_zero: bool, page_filter: str | None,
        serves_filter: str | None = None, include_terminal: bool = False) -> int:
    if not WIKI_DIR.is_dir():
        log(f"ERR: no wiki/ directory under {SCOPE_ROOT} — run from a research-scope root")
        return EXIT_USAGE
    pages = collect_pages()
    out_edges, in_edges = build_graph(pages)
    scored = [score_page(k, pages, out_edges, in_edges) for k in pages]
    if serves_filter:
        # Relevance is a FILTER, not a weight: scores stay exactly what they were,
        # so "frontier inside decision D1" and "frontier overall" rank the same
        # pages the same way. A filter that matches nothing is a legitimate answer
        # ("no frontier inside this decision"), unlike --page, which names one
        # specific page and so is a usage error when absent.
        scored = [s for s in scored if serves_filter in s["serves"]]
    if page_filter:
        # An explicit page name outranks the ranking filters: `--page` asks
        # "what does this page score", which stays a fair question for a
        # deprecated or pruned node an auditor is looking up.
        key = Path(page_filter).stem
        matched = [s for s in scored if s["title_key"] == key or s["path"] == page_filter]
        if not matched:
            scoped = f" inside decision {serves_filter}" if serves_filter else ""
            log(f"ERR: no scoreable page matches '{page_filter}'{scoped}")
            return EXIT_USAGE
        scored = matched
    else:
        if not include_terminal:
            scored = [s for s in scored if s["status"] not in TERMINAL_STATUSES]
        if not include_zero:
            scored = [s for s in scored if s["score"] > 0.0]
        scored.sort(key=lambda s: (-s["score"], s["title_key"]))
        scored = scored[:top]

    if want_json:
        print(json.dumps({
            "generated": datetime.now(timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z"),
            "halflife_days": RECENCY_HALFLIFE_DAYS,
            "page_count_scoreable": len(pages),
            "serves_filter": serves_filter,
            "terminal_excluded": not include_terminal and not page_filter,
            "results": scored,
        }, indent=2, ensure_ascii=False))
    else:
        print("# Boundary Score Report")
        print(f"scoreable pages: {len(pages)}; halflife: {RECENCY_HALFLIFE_DAYS} days")
        if serves_filter:
            print(f"decision filter: serves {serves_filter}")
        if not scored:
            print("\nNo positive-score frontier pages found.")
        else:
            print("")
            print("| # | score | out | in | age_d | title | path |")
            print("|---|---|---|---|---|---|---|")
            for i, s in enumerate(scored, 1):
                print(f"| {i} | {s['score']:.3f} | {s['out_degree']} | {s['in_degree']} | "
                      f"{int(s['age_days'])} | {s['title']} | {s['path']} |")
    return EXIT_OK


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser()
    p.add_argument("--top", type=int, default=DEFAULT_TOP)
    p.add_argument("--json", action="store_true")
    p.add_argument("--include-score-zero", action="store_true",
                   help="Include pages whose score is zero or negative in the output")
    p.add_argument("--page", default=None, help="Score a single page by path or stem")
    p.add_argument("--serves", default=None, metavar="DECISION_ID",
                   help="Keep only pages whose `serves:` names this declared "
                        "decision (e.g. D1) — the frontier inside one decision")
    p.add_argument("--include-terminal", action="store_true",
                   help="Include deprecated/pruned pages, which the frontier "
                        "excludes by default (§3: they have left the graph)")
    args = p.parse_args(argv)
    if args.top < 1:
        log("ERR: --top must be >= 1")
        return EXIT_USAGE
    return run(args.top, args.json, args.include_score_zero, args.page,
               args.serves, args.include_terminal)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
