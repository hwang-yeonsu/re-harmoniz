---
name: modal-interchange
description: "re:Harmoniz fusion pass — borrow from a parallel key. Adjacent mode: find two or three neighbouring fields that face the same structural problem as a question, research them with isolated researchers, and add what transfers (with the conditions it transfers under) to the living answer. Cross-scope mode: borrow from a sibling reharm scope and mint a cited mashup. Triggers: reharm modal-interchange, modal interchange, adjacent fields, what do other fields do, 인접 분야, 주변 연구 융합, 모달 인터체인지, 크로스 매쉬업, cross-scope mashup"
---

# reharm:modal-interchange — Fusion Pass

Borrow chords from a parallel key. Most practical questions were already answered somewhere nearby — in a field that faces the same structural problem, in the track record of similar efforts, or in a sibling scope — and this skill brings that in **with its transfer conditions attached**.

**Read `${CLAUDE_SKILL_DIR}/../../EVOLUTION.md` (the protocol, at the plugin root) by section; it governs this skill.** The file is too long to print whole (a command's output is cut above 30,000 characters): find the headings with `grep -n '^##'`, then read each section you need in a call of its own. Before you start: §14 (the answer it extends) and §16 (adjacent fusion and the transfer rule). When you get there: §6 (fuse mode, egress hygiene) for a pass on the web, §2 (mashups and `borrowed:` snapshots) for cross-scope mode.

**Pick the mode from the arguments:** a second scope path (optionally followed by the question ID whose answer the mashup lands in) → **cross-scope mode**; a question ID, a field or topic name, or nothing (with one open question) → **adjacent mode**. **Every outcome writes its `log.md` line naming the answer** — a transfer found, none found, nothing usable offline — because `reharm:pushing` reads that line to know the pass was tried (row 16).

## Adjacent mode — neighbouring fields

1. **Resolve the scope and the answer.** The question's living answer must exist (no answer → recommend `reharm:voicing` and stop). Read its `## Frame`, `## Options`, `## Cruxes` and `## Adjacent evidence`.
2. **Name the structural problem.** Restate the question without its domain words — the mechanism or tension it turns on (*"a gate that must block on failure"*, *"a measure that stops tracking the goal once people optimize for it"*, *"two layers that run on different cadences"*). Then pick **two or three neighbouring fields** that face that same problem — the user's named fields first; otherwise propose them with one line each on why, and let the user adjust.
3. **Fuse** (§6 fuse mode). Resolve the **absolute** path of the shared worker `${CLAUDE_SKILL_DIR}/../reharmonization/researcher.md` (e.g. with `realpath`), then spawn **one isolated researcher per field, in parallel**, each told to "read `<abs researcher.md>` in a call of its own and follow it", receiving inline: `mode: fuse`, its field, the structural problem, the answer's `## Frame` and crux rows, the decision row, the scope path, content language, source policy, `Web search` toggle, and the existing `sources/` stems. If sub-agents cannot be spawned, run the fields in-context one at a time under the same contract and record `researchers ran non-isolated` (§6). **`Web search: disabled` → spawn no researcher**: re-read the scope's own `sources/` for each field offline and record `offline`; nothing relevant there → say so, write step 5's log line with `→ none (offline)`, and stop (§6). Read the digests and the `sources/` pages they land — never raw fetched bodies.
4. **Extend the answer — append only.** Add `## Adjacent evidence` rows: field/context · **what transfers** (the form — a mechanism, structure, failure mode, procedure) · **transfers if** (the conditions in A under which the form still applies) · bearing (which option or crux it moves, and which way). Add new options to `## Options` with `Status` `open` and new crux rows as `open` (only what passes the crux test, §14; next free `C` ID, `Next probe` opening with its kind — a magnitude to measure in A is `pilot`, §14); link every source the researchers landed, in a row or on the `Also read:` line, which also names any implication this pass leaves to the next session (§14) — a magnitude the verdict would need from another field becomes a crux to measure in A, never a borrowed number (§16). **Do not change the verdict, the crux readings, or the confidence**: the next session folds the additions in and its `transfer` lens judges them.
5. **Close out**: set the answer's `updated` to today if you added anything to it (§14); refresh `index.md`, overwrite `hot.md`, prepend `## [date] modal-interchange | D1 × <fields> → N transfers` (plus `· offline`, and the failed fetches from the researchers' `gaps`, §6.2). Lint from the scope root.

## Cross-scope mode — a sibling reharm scope

1. **Resolve both scopes**: scope A (where results will live — the requester) and scope B (the donor). Both must be research scopes.
2. **Staged reconnaissance — three widening passes, no full crawl**:
   - ① `hot.md` → `index.md` of each scope (orientation — the Questions tables first: what each scope is answering and how far it has come).
   - ② **Sweep**: scope B's answers (bottom line, `## Options`, `## Cruxes`) and every claim/mashup's frontmatter + first body line in both scopes (grep-cheap).
   - ③ **Drill-down**: read at most **5** candidate pages in full after shortlisting.
3. **Contrast**: shortlist pairs where ① scope A's open crux is answered — or sharply bounded — by scope B's evidence or verdict, ② the same problem meets different solutions, ③ one side's `## Objections & Limits` or `## Conditions & risks` is answered by the other side's mechanism, ④ the two contradict.
4. **Synthesize** each adopted pair into **scope A's `wiki/mashups/`**:
   - Frontmatter per EVOLUTION.md §2 with mandatory new-node defaults (`type: mashup`, `status: seed`). Set `evidence_class` by the mashup's **own** verification path, not the donor's: what crosses domains is the **form** — an axis, a mechanism, an asymmetry — never the magnitude, so when the conclusion turns on a rate or size that exists only in scope A, declare `field`.
   - **Carry the donor's state into the mashup, don't launder it** (§2): `confidence` no higher than the weakest premise (borrowed ones included); a load-bearing donor still below `developing` in its own scope goes into `## Objections & Limits` naming that state. Note which decision each donor served and how it went (`donor_decision:`).
   - **Set `serves:`** to the scope-A decision(s) it bears on. A crossover that bears on none of scope A's open questions is not a mashup — file it in `wiki/questions/` as an observation with both donor links.
   - **Mint a `borrowed:` snapshot** (§2) — one entry per donor node: `node` (wikilink), `scope` (absolute donor-scope path), `status_at_mint`, `gen_at_mint`, `date`. This is the drift baseline reharmonization Phase A checks.
   - Scope B's knowledge is **cited by wikilink only — never copied or moved** (single source of truth). Scope B's nodes are never edited. `sources:` lists wikilinks to both originating nodes.
5. **Land it in the answer.** Add the mashup to scope A's answer — the one named in the arguments, else the one the crossover bears on — as an `## Adjacent evidence` row (what transfers · transfers if · bearing), set the answer's `updated` to today (§14), and link the mashup from the crux row it informs — that link is also its inbound edge, so it is not an `orphan`.
6. **Declare the donor links** — add each donor stem to the scope `CLAUDE.md` `Allowed external wikilinks:` toggle (with a comment naming the donor scope and the date), so cross-scope citations read as `allowed_external` rather than unresolved noise.
7. **Close out scope A**: `index.md`, `hot.md`, `log.md` (`## [date] modal-interchange | A×B → D1` — name the answer it landed in; `reharm:pushing` reads it to avoid recommending the same pass twice). Lint from the scope root: expect `clean: true` with the donor links under `allowed_external`.

## Constraints

- **Append, don't decide.** Neither mode changes a verdict, a crux reading or a confidence; additions are judged by the next session's red team (`transfer` lens) and dig.
- **The transfer rule is mandatory**: every borrowed row says *what transfers* and *transfers if*. A row without conditions is an anecdote, and the `transfer` lens will treat it as one.
- If no genuine crossover exists, do not force one: file "no interchange found + why" in scope A's `wiki/questions/`, log `## [date] modal-interchange | A×B → D1: none`, and stop.
- New mashups are born `seed`; donor nodes are cited, never edited. Researchers are isolated and bounded (§6 fuse mode: ≤3 fields × ≤2 rounds × ≤5 fetches); `Web search: disabled` → adjacent mode can only use what the scope already holds, and says so.
