# Research_<TOPIC> — Research Scope

## 1. Purpose & Boundaries

<One paragraph: what this scope researches, and what is explicitly out of scope.>

### Goal & Open Decisions

<!-- EVOLUTION.md §1/§10 — the block every relevance rule reads. Each open row gets one living
     answer (wiki/deliverables/, §14) — that is where the research happens. Target selection (§4 Phase B),
     claim verification depth (§5.1), the pruning sweep (§4 Phase C) and the §7 progress counters are all
     measured against these rows. Keep them current: settling a decision means flipping its Status,
     which is what lets the next session prune the branches it carried. -->

**Goal:** <one line: what acting on this research would accomplish>

| ID | Decision to settle | Status |
|---|---|---|
| D1 | <the question as it will be acted on — "under A, do we adopt B for G?" or "how do we wire X into Y?" — settled by something done OUTSIDE the wiki: a design choice, a build/deploy step, a spend, a guardrail> | open |

<!-- Rules of thumb:
     · No rows yet? Run /reharm:voicing on the topic (topic mode): it maps the topic and proposes the
       questions worth answering; you write the rows. Then /reharm:voicing D1 drafts D1's first answer.
       An open row with no answer is reported (`open_decision_without_answer`).
     · A decision is something you DO, not something the wiki records. "The claim reaches hardened"
       is bookkeeping, not a decision.
     · Statuses are `open`, `settled`, and `superseded`. Anything else reads as open, so a typo can
       never retire a decision by accident, and is reported. The same holds for the row's shape: extra columns are
       ignored, only the status cell's FIRST WORD is read (`open (2026-07 재확인)` is fine), and a row
       the linter still cannot read is reported (`unparsed_decision_rows`) rather than dropped — a
       dropped row would retire its decision and put every claim serving it on the prune queue.
     · `superseded` is for a decision that stopped being the RIGHT QUESTION — reframed, split, or made
       moot — as opposed to one that was answered. Leave its row here, write the successor into its
       text (`→ D4, D5`, or `→ none: moot because …`), and re-bind its claims via /reharm:critique.
     · NEVER delete a row to reuse its ID. Every `serves: D1` in the wiki would silently re-point at
       the new decision; wiki-lint reports the collision as `duplicate_decision_id`.
     · Start with one if that is all you have. Starting with none leaves the loop unsteered, and
       wiki-lint reports it (`no_decisions_declared`) once claims, sources or answers exist.
     · Do not leave this template's placeholder row in place: it still reads as an open D1, and
       wiki-lint reports it under `unparsed_decision_rows`.
     · Answers bind to these IDs via `question:`, claims via `serves:` (§2). A claim bound to nothing
       is a prune candidate, not an error — claims are crux evidence ledgers in 2.0, minted only when a
       crux needs a page of its own (conflicting sources, a field result to import, a reading several
       questions lean on). -->

## 2. Metadata (the scope is not a code workspace)

- **Code workspace path(s): `<absolute path — fill in>`**
- Experiment lane: experiment reports produced in the workspace land in this scope's `.raw/experiments-results/` (the field-origin convention) and re-enter through `reharm:root`; `reharm:reharmonization` Phase C imports their conclusions — with the conditions they held under — into the crux they bear on (and its ledger claim's `## Field Evidence` when it has one — the evergreen gate). External material (papers, web, repos) lands elsewhere under `.raw/` and becomes a source page with implications for the open questions.
- Deep-research lane: reports returning from a §13 escalation land in `.raw/deep-research/` and re-enter through `reharm:root` (their `sources/` pages are `origin: secondary` with `derived_from:` ancestry).
- These lane declarations are **canonical** (EVOLUTION.md §1): skills route results by what this section declares, so a legacy lane name (e.g. `.raw/experiments/`) stays valid in a scope that declares it here.

## 3. Protocol

- This scope follows the **re:Harmoniz protocol** (`reharm` plugin, `EVOLUTION.md`): one living answer per open question (§14), crux-driven 5-phase evolution sessions, the claim maturity ladder for crux ledgers, report templates.
- `.raw/` is immutable. Frequent revision of wiki nodes is encouraged.
- Unsure what to do next here? Run `/reharm:pushing` (read-only) — it reads this scope's decisions and state, then recommends the next skill (map the questions / draft an answer / seed / dig a crux / rule / prune / settle).

## 4. Adversarial Verification (applies to any research loop running in this scope)

- **The answer is attacked the way practice would attack it (EVOLUTION.md §5).** Each session's revised answer goes to an isolated red team — `premortem` (it was acted on and failed: why?), `alternative` (steelman the option not picked), `transfer` (was the evidence observed in a context like ours?). Objections are graded by what they do to the action: `fatal` (changes the verdict) / `condition` (written into the answer's conditions, a staged step or a kill criterion) / `note`. **Never shrink the question to escape an objection** — reframing is an owner ruling. Pass = no unresolved `fatal`; re-judged **at most once** per session — and a `condition` absorbed by changing the verdict itself takes that re-judge too. Absorbing keeps the bottom line to three lines.
- Every answer carries a **confidence = recommendation strength**, capped by the weakest open crux that could still flip the verdict, and `medium` at most while the answer is at `generation` 1, before a red team has passed it (§14). Every claim carries evidence confidence: high (multiple independent sources agree) / medium (single good source) / low (speculation, unverified).
- **Claim refuters run only where a crux reading rests on one contested claim, and judge the claim as used** — a flaw that would not change that use goes to `notes`, not to a refutation (§5 materiality). **Depth follows decision role (EVOLUTION.md §5.1)** — spend the full pass only where a decision rests on the node:
  - **load-bearing for an open decision** (flipping it changes which way the decision goes) → all three lenses (coherence / evidence / reproducibility), pass only if **≥2 of 3** fail to refute it.
  - **serves an open decision but is not load-bearing** → **one** lens, chosen by `evidence_class`: `literature`→evidence, `field`→reproducibility, `design`→coherence. Earns currency and a refreshed `last_challenged`, but no generation, and cannot pass the `hardened` gate.
  - **bears on no open decision** → not verified at all; it is a prune candidate (§3).
- When materially uncertain, refute. Judges — red-team lenses and refuters alike — work in isolation and never see the session narrative (refuters not even which depth they are running at).
- Valid objections are never discarded — absorb them into the node's `## Objections & Limits`, kept compressed to the *current* set (≤2 lines each; resolved objections live on in the session report and git — EVOLUTION.md §2). A node is re-judged **at most once per session** after absorbing; residue becomes an open question rather than another round.

## 5. Seed Source Candidates (input queue for reharm:root)

| Priority | Source | Notes |
|---|---|---|
| 1 | <note / URL / file> | |

## 6. Toggles & Status

- Content language: <!-- the language node bodies are written in, e.g. Korean (EVOLUTION.md §9); root fills it at scaffold time -->
- Web search: enabled <!-- or: disabled — then no researcher is spawned; scans and digs re-read only what this scope holds (§6); a first look at your data files still goes out, `Trials: disabled` stops it (§6.5) -->
- Trials: enabled <!-- or: disabled — then a session only reads: it runs nothing itself (§6.4) and does not open your data (§6.5) -->
- Source policy: prefer peer-reviewed / official docs / primary sources; do not cite social media, forums, or undated pages as high-confidence <!-- edit per domain; scopes the §6 evidence lens -->
- Experiment runner (optional): <!-- external runner entry point, e.g. /autoresearch:plan — the field-experiment designer hands off here (EVOLUTION.md §12). Leave it empty to use the plugin's default runner-worker: the designer records its worker-doc path per node at design time (recorded, never inferred). A `<…>` value counts as empty. -->
- Research escalation: <!-- external deep-research entry point (EVOLUTION.md §13) — leave unset to keep the bridge closed; pushing only recommends escalation when this is set -->
- Allowed external wikilinks: (none) <!-- comma-separated stems (e.g. 볼트노트, [[다른스코프노드]]) that are deliberate cross-scope citations; wiki-lint reports them as allowed_external instead of unresolved noise -->
- <YYYY-MM-DD>: scope created. Nodes: 0.
