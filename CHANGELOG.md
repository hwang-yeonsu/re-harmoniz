# Changelog

All notable changes to the `reharm` plugin are documented here. The format
follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] — 2026-12-23

**The protocol answered the wrong question well.** 1.0.0 aimed research at decisions but kept the
*claim* as the unit of evolution, so a practical question — *"under context A, is approach B a
reasonable way to get G?"* — was still decomposed into atomic propositions, each graded for truth.
Three things followed in real use. Refuters graded drafting quality, so nearly every mutation was
refuted and the only way through was to shrink a claim until it was too small to act on. The answer
waited on the claims, and its confidence was pinned to the weakest one, so the most useful page in a
scope — usually a how-to answer — was always rated the least trusted. And nothing explored the
question before research dug into it, so a wrong frame was found late and fixed by hand: owners
re-aiming a scope after the claim graph had grown around the wrong question. Neighbouring research
entered only through a second reharm scope, which most users never have.

2.0 inverts the order: **the answer comes first, and research exists to improve it.** Each open
question gets one living answer — a provisional verdict on day one, its options, and the few cruxes
that would flip it. Every session digs the crux worth the most, revises the answer, and red-teams the
revision the way practice would. Each piece is borrowed from fields that already work this way:
recommendation strength kept apart from evidence certainty (GRADE evidence-to-decision frameworks),
targets chosen by value of information, transfer conditions for borrowed evidence (realist
evaluation's context–mechanism–outcome), the outside view before the inside story (reference-class
forecasting), and the premortem as a red-team lens.

This is 2.0.0 because the unit of evolution changes and the §7 evaluator (schema v4) grades a session
differently. Every change is additive: pre-2.0 scopes, claims, deliverables and evals stay valid —
lint-clean, no migration — and each is converted only when a skill next touches it; the new lint
signals are warnings that never break `clean`.

### Added

- **The living answer** (§14): one page per question in `wiki/deliverables/` (`type: deliverable`,
  identity = `question:`), body contract `**Bottom line:**` · `**Confidence:**` · `## Frame` ·
  `## Options` · `## Cruxes` · `## Adjacent evidence` · `## Answer` · `## Conditions & risks` ·
  `## Next probes`. Optional `generation` / `confidence` / `last_challenged`. **Confidence means
  recommendation strength**, capped by the weakest open crux that could still flip the verdict; a crux
  stops capping it when it is resolved *or* when the verdict is restructured to be robust to it (a
  staged pilot whose kill criterion observes the crux — counted only once it is pre-registered, so
  the kill criterion is frozen — a hedge, a check run before acting). A crux is
  `robust` only when the recommended action in that context is the same whichever way it resolves — a
  condition nobody will check keeps it open — and only a red-teamed session or an owner ruling retires
  one. `**Unresolved:**` lines mark what no red team has cleared (a fatal still standing, or a verdict
  changed outside a session). Answers gain a generation only by surviving the red team; **answerable**
  means it survived one, no open crux could flip the verdict, no `**Unresolved:**` line stands, and no
  planned or running experiment would change the bottom line.
  Each crux's `Next probe` opens with its kind (`dig` · `pilot` · `ruling` · `escalate`) and each
  option carries a `Status`, so routing never has to interpret prose; `last_challenged` first appears
  with a red-team pass.
- **`reharm:voicing`** (§15, new skill + `/reharm:voicing`): direction exploration. Question mode
  frames a question (context, approach, what "reasonable" means, stakes), proposes reframes (wider /
  narrower / inverted — filed for the owner, never applied), scans the landscape with isolated
  researchers (state of practice, alternatives, reference class, neighbouring fields), lists options
  and 3–6 cruxes, and writes the day-one answer. It starts from what the scope already holds: sources,
  the claims that serve the question (a 1.x scope's verified knowledge), and, when the question replaces
  a superseded one, that question's answer, whose readings, owner rulings, options and citations carry
  over. Topic mode proposes candidate questions; the owner picks which become decision rows.
- **Adjacent fusion** (§16): an `adjacent` angle in every scan and dig, a `transfer` red-team lens,
  and a modal-interchange adjacent mode. The rule: the **form** transfers (a mechanism, structure,
  failure mode, procedure), the magnitude does not — every adjacent row records *what transfers* and
  *transfers if*, and a magnitude the verdict needs becomes a crux to measure in context.
- **The answer red team** (§5, `skills/reharmonization/redteam.md`): three isolated lenses —
  `premortem`, `alternative`, `transfer` — each returning at most five objections graded by impact on
  the action (`fatal` / `condition` / `note`). Objections become conditions, staged steps or cruxes;
  the question is never shrunk to escape one — and an answer that narrowed it is itself a `fatal`.
  Every fatal goes back to one isolated re-judge (none is cleared in-context); a fatal still standing
  downgrades the verdict and leaves an `**Unresolved:**` line instead of grinding the session. When
  nothing is left to dig but the answer has never survived a red team or carries an `**Unresolved:**`
  line, a **red-team-only session** skips the dig and goes straight to the red team. Lenses read the
  cited evidence — and the sources behind cited ledgers — by absolute path, not inline (a well-cited
  answer ran to hundreds of KB per lens). A `condition` absorbed by changing the verdict itself takes
  the same re-judge, whose own objections never change the verdict again (they become
  `**Unresolved:**` lines); absorbing keeps the bottom line to three lines.
- **The shared researcher worker** (`skills/reharmonization/researcher.md`), with three bounded §6
  modes — `scan` (voicing), `dig` (four angles: direct · practice · adjacent · counter), `fuse`
  (neighbouring fields). It lands sources with their context and `## Implications`, returns a digest,
  and never issues verdicts. Sources are named from their URL after a check for the URL already
  landed, so parallel angles never land one twice; a WebFetch capture is marked as a digest, not verbatim; failed fetches come back under
  `gaps` and are listed in the report. With `Web search: disabled` no researcher is spawned — scan,
  dig and fuse re-read only what the scope holds.
- **`wiki-lint.py` living-answer signals** (warnings): `open_decision_without_answer` (an open
  decision no answer's `question:` names), `answer_missing_cruxes` (an answer to an open decision
  with no `## Cruxes` heading outside code fences) and `duplicate_answer` (two pages answering one
  open decision). A trailing YAML comment, as every §2 example carries, is no longer read as part of a
  frontmatter value, by either script. A decision row still holding the template's `<…>` placeholder, or
  whose status is none of `open` / `settled` / `superseded` (`**settled**`, `done`), still counts as open
  but is now reported under `unparsed_decision_rows`, and
  `no_decisions_declared` now fires once sources or answers exist, not only claims — a 2.0 scope may
  have no claims at all. `duplicate_answer`'s hint says how to fold: each folded page becomes a
  pointer whose `question:` links the survivor, so it answers nothing. Covered by 26 new tests.
- **§7 schema v4** answer counters — `cruxes_retired`, `verdict_changed`, `answer_generation_gained`
  — plus `sources_landed` / `adjacent_sources`, and change-strategy **case 4** (*the answer is being
  polished, not advanced*: no crux retired and no verdict moved in three sessions), which routes to
  re-exploration (`reharm:voicing`) rather than another dig; when it fires together with another
  case, case 4 is the one reported.
- **Autonomous loop**: voicing runs automatically in question mode only; owner-only work (settling,
  values cruxes, manual runs, escalations, reframes, the claims it may not prune) is filed once in
  `questions/` under a fixed name and passed over instead of re-fired every tick (critique closes
  each notice once it acts on it, and notices never count as aged or stuck questions); the active
  decision is picked only among decisions with work the loop may do, and `STOP("awaiting-owner")`
  ends a run when none is left — after landing unprocessed `.raw/` material and filing every owner
  notice. JUDGE imports a landed result first (even for a run started by hand), launches a `planned`
  experiment the gate allows only while its crux is open, and stops with `bad-scope` on an unreadable
  decision row; when pushing offers nothing the loop may take, the loop does the active decision's
  remaining work directly instead of stopping. No skill asks the owner inside a tick.
- **The loop runs step after step** and stops only for what is the owner's to decide. In dynamic mode
  a tick's first call schedules the next one, which can only start once the tick is over: ticks follow
  each other without a pause (it used to be 20–30 minutes), and a tick that dies on an error is followed
  too. The lock carries the session ID and the action under way, so the next tick takes over at once and
  puts the death on record: it counts against `MAX_ITERS`, and the same action dying twice is passed over,
  so a crash that repeats cannot run up cost without end. A session removes only its own lock. A loop you
  interrupt stays stopped (while an experiment is running, tell it to stop instead: the run's end wakes
  the session). A finished experiment wakes the loop by itself, so waiting for one no longer polls. The
  idle-time fusion pass is reachable (`awaiting-owner` used to end the run before it), and skips an answer
  that is ready to settle and a sibling scope with nothing to cite. A stop reports each question's verdict
  and what waits for the owner, and `/loop` picks up from there after `/reharm:critique`.
- **One stuck item no longer ends a run.** An action gets one retry and a stagnation verdict one remedy;
  what still does not move is passed over for the rest of the run (ledger field `passed`), and the loop
  goes on with everything else, a stalled question's measurements included, before it stops with
  `stuck`. Your own `/loop` marks the start of a run in the ledger, so a restart gets a fresh count and
  tries those items again.
- **Runs the loop cannot finish are handed over in a form it can pick up again**: a `run-` verdict in
  `reharm:critique` (supplied · will run it · will watch it in the rollout · dropped), after which the
  loop registers an abandoned run afresh; `runner: owner` on a pre-registration only the owner can run,
  so no worker is sent to imitate a production rollout; and a launch line in the node, so a run that
  was lost is told from one started by hand (a `running` node without that line is asked about once,
  since it holds up every other run). A pass/fail limit only the owner can set gets a
  provisional value and is filed as a `ruling`; the loop never turns a verdict on it, and the ruled value
  replaces it.
- **`tests/test_loop_template.py`** — Claude Code cuts `loop.md` at 25,000 bytes; the test keeps the
  template below that, since the steps that unlock and end the loop sit at its end.

### Changed

- **Claims are crux evidence ledgers** (§2): minted only when a crux needs a page of its own —
  conflicting sources to adjudicate, a field result to import, a reading several questions lean on.
  The maturity ladder, the independence gate and the three refuters still govern them; the refuters
  run only where a crux reading rests on one contested factual claim.
- **Claim refuters judge the claim as used** (§5, `refuter.md`): a new `use:` input quotes the crux
  reading or verdict that relies on it, and a materiality rule sends a flaw that would not change that
  use to `notes` instead of a refutation.
- **`reharm:reharmonization`**: one question, one crux per session, picked by value of information
  (impact × uncertainty × reach); Phase C digs it with four isolated researchers and revises the
  answer; Phase D red-teams the answer; claim refuters run only where a crux needs them.
- **`reharm:root`** no longer mints claims or stages drafts: one source → one `sources/` page with
  its context, `## key_claims` and `## Implications` per open question. A bare topic routes to
  voicing. Every source page records the `.raw/` file it came from in `raw:`, so landed material is
  told apart from unlanded without matching stems, and a source never reuses a stem taken elsewhere
  in `wiki/` (a result named like its experiment node becomes `<stem>-result`).
- **`reharm:ensemble`** refreshes the living answer from what the wiki holds (no research, no
  generation); with no answer yet it recommends voicing.
- **`reharm:critique`** becomes owner rulings: settle an answerable question, rule on cruxes that
  turn on values or risk appetite, adopt or reject reframes, clear `**Unresolved:**` lines, and
  prune or re-bind claims — with the new prune reason *no open crux rests on it*. Its log line records how
  many prune candidates the owner chose to keep, and `reharm:pushing` does not raise the same ones again.
- **The §7 stagnation window is the last three sessions on the same question**, not in the scope: a
  question that stalled no longer gets the next one judged stagnant after its first session, and
  `reharm:pushing` and `reharm:voicing` read the verdict per question, so a session on another question
  no longer hides it.
- **§7 change-strategy case 3** also requires no crux retired and no verdict moved: sessions no
  longer settle decisions (the owner does), so a crux ledger passing its full-depth check would
  otherwise trip it while the answer advances. It is evaluated only when all three rows carry the
  answer counters, so a mixed pre-2.0/2.0 trail cannot trip it.
- **`reharm:pushing`**: a 17-row cascade that frames before it researches (no questions → voicing
  topic mode; no answer or no crux table → voicing) and routes each crux to the one probe that can
  move it (dig, pilot/experiment, owner ruling, escalation). Those rows key on the top open crux that
  is not already waiting on its run, so a lower-ranked pilot never pre-empts the dig and a
  pre-registered one never blocks the table; nor does one already escalated, or one whose result arrived
  through another question's run. No move is recommended twice on the same trigger: the
  stagnation rows fire once per eval, the fusion pass once per revision. Row 6 also routes a landed
  field result to an import-only session and skips an eval that names no failed check; row 4 skips
  dot-prefixed tool state and sources root already failed to land.
- **Staleness is exact** (§14): every revision links each source it read whose implications name
  the question — inline, or on an `Also read:` line — so stale means a source naming the question
  that the answer does not link, or an owner ruling whose crux row critique marked
  `not folded in yet`. One refresh clears both; no date arithmetic decides it (dates cannot tell two
  events of one day apart). Phase E stores the final lint, run after the eval exists, as
  `wiki/meta/lint/E####.json`.
- **`reharm:modal-interchange`**: adjacent mode added; cross-scope mashups also land in the
  requesting answer as an `## Adjacent evidence` row. Every outcome — including none found — logs a
  line naming the answer, which is how pushing recommends the pass once per revision.
- **`reharm:experiment-design`**: targets cruxes only a measurement or a pilot can retire; for a pilot
  the CONFIRM/REFUTE rows are the adopt and kill criteria. It asks once for a missing workspace path —
  never when run unattended — and the handoff says to flip the node to `running` at launch.
- **Loop CONFIG meanings**: `MAX_ITERS` counts one run, not the ledger's lifetime — starting `/loop`
  again starts a new count (the wizard now recommends 30), and ticks spent waiting for a run do not
  count. `STOP_ON` makes the loop leave a decision alone, not stop, once the verdict's remedy
  (re-exploring, re-aiming, a wider scan) has run and the next session still earns it.
- **A run that comes back blocked or times out** is filed for the owner (`run-<ID>-<C#>`) and the loop
  goes on with the rest; one that was lost (it ended without a report, say because the session was
  closed) is launched once more first; `reharm:pushing` lists its crux as waiting
  instead of recommending the same design again.
- **No crux is left without a route, and no session's work passes for more than it is**: a crux row with
  a missing or unknown probe kind reads as `dig`; `reharm:ensemble` hands a `pilot` or `escalate` crux
  whose evidence has landed to the next session; a session's revision carries an `**Unresolved:**` line
  until its red team has run, so one cut short never looks like one that survived.
- **`templates/runner-worker.md`** starts a long run detached and waits for it: Claude Code kills a
  background command after 30 minutes by default, and a worker that returns early reads as a lost run.
  A worker sent after a lost run picks up what the first one left, finished or still going. The run gets a
  process group of its own, so a run the loop gives up on (`EXP_TIMEOUT`) is stopped whole: stopping only
  the recorded process left the actual work running.
- **`reharm:loop-setup`** does not ask again for values given in the command, asks for a missing
  code-workspace path while you are still there, warns that a permission prompt stops an unattended loop,
  and always fills `EXP_TIMEOUT` (left as a placeholder, it sent every later run through the full
  interview again).
- **Templates and docs**: the scope `CLAUDE.md` template (question-shaped decision rows, the red team
  in the verification summary), the E#### report (`## Question & Crux`, `## Answer revision`,
  `## Red team`) and index (a Questions table first) templates, the loop template and both guides,
  `loop-setup`, the command wrappers, README and SKILLS (EN/KO). The scope template gains a
  `Content language:` toggle, its runner placeholder becomes a comment so it no longer reads as
  configured.

### Removed

- `.reharm-draft/` staging and per-source claim drafting in `reharm:root` (claims are minted in
  sessions, against a crux).
- `MAX_TARGETS` from the loop CONFIG — an iteration digs exactly one crux.
- The loop's `exec-blocked-needs-human` stop — see the blocked run above.

### Upgrading

- A scope with no open decision yet — one that predates the decision block — starts with
  `/reharm:voicing` in topic mode: it proposes candidate questions from what the scope already holds,
  and you pick the rows.
- Run `/reharm:voicing D1` for each open decision (`wiki-lint.py` lists them under
  `open_decision_without_answer`, or `answer_missing_cruxes` for a pre-2.0 deliverable already keyed
  to the decision). It writes a day-one answer, or converts a pre-2.0 deliverable —
  `## What would change this conclusion` becomes the crux table, `## Load-bearing seeds` the crux
  readings, `## Open caveats` the conditions, except a caveat that could flip the verdict, which
  becomes a crux — and runs its landscape scan either way. A pre-2.0 deliverable keyed to a
  `questions/` page that asks the same question is found, re-keyed to the decision ID and converted
  in place, and its question page flips to `answered`. Existing claims keep their state; those no
  crux cites become prune candidates, reported and never auto-applied. Expect `unassigned_claims` to
  list every pre-1.0 claim once the first decision row exists: none of them carries `serves:` yet.
- **Refresh `.claude/loop.md` before the next unattended run** — re-run `/reharm:loop-setup`; its fast
  path detects the older body and keeps your CONFIG values. A 1.x body predates voicing and the
  owner-only rules: the 2.0 skills refuse owner-only verdicts under delegated authority, but the old
  body cannot route around them.
- An experiment a 1.x loop left at `status: running` has no `Launched` line, so the new loop cannot tell
  whether it still runs: it asks you once (`run-<ID>-<C#>`) and launches nothing else until you answer. To
  settle it beforehand, set the node back to `planned` if the run is dead, or add
  `Launched <date> by the owner` under its `## Handoff` if it is still going.
- A decision row whose status cell opens with anything but `open`, `settled` or `superseded` (`**open**`,
  `TBD`, `진행 중`) still counts as open, but it is no longer passed over in silence: `reharm:pushing`, the
  loop wizard and the loop ask for the cell to be fixed before they go on. `wiki-lint.py` lists such rows
  under `unparsed_decision_rows`.

## [1.0.0] — 2026-08-04

**The protocol optimized the wrong thing.** It graded propositions on truth and counted generations
as progress, so a scope could harden five nodes a session while every decision it existed to settle
stood exactly still — and every other metric read healthy while it happened: lint clean, survival
rate high, generations climbing. Three mechanics produced that. The node *unit* was "a single
verifiable assertion", which rewards splitting a mixed claim into finer propositions — and a
proposition fine enough to be cleanly true is usually too fine to act on. The *cost* was fixed at
three refuters per mutation with an uncapped absorb-revise-re-judge loop, spent identically on a
claim a decision hinged on and a claim nothing rested on. And the *objective function* (§7) could
only count generations, sources, and survival rate; it had no way to notice that nothing had moved.

The fix generalizes three things the plugin already did right in one place each: the §12 decision
gate ("what differs outside the wiki?"), the §1 field-origin rule ("claims only for decision-changing
findings"), and §14's load-bearing test ("negating it changes the verdict"). All three now apply at
every step that spends anything. Schema changes are additive — `serves:` is optional and `pruned` is
new — so every pre-1.0.0 node and scope stays valid with no migration, and the relevance rules simply
stay inert until a scope declares its decisions.

This is 1.0.0 rather than 0.16.0 because §3/§5/§7 change *meaning*: the same session, graded by the
new evaluator, can come out differently.

### Added

- **`### Goal & Open Decisions`** (§1, §10 — scope `CLAUDE.md`, required): the goal in one line plus
  one `| D1 | <decision> | open |` row per decision the scope exists to settle. A decision is
  something you do outside the wiki; "the claim reaches `hardened`" is bookkeeping. An unrecognized
  status reads as `open`, so a typo can never retire a decision and thereby let a node be pruned
  against it. `wiki-lint.py` reports a missing block as `no_decisions_declared` — but only once
  evolving nodes exist, so a fresh scope stays quiet.
- **`superseded` decision status** (§1): the path for a decision that stops being the *right
  question* — reframed, split, or made moot — as opposed to one that was answered. Recording that as
  `settled` would leave a false record that the scope answered something it never did. Three rules
  make it safe: the row **stays in the table** (so an ID can never be recycled under existing
  `serves:` pointers — a repeat is reported as `duplicate_decision_id`); its nodes are **re-bound to
  the successor** before anything is cut (`stale_serves_target`, and `reharm:critique` offers
  *re-bind* ahead of *prune*); and reopening a `settled` decision is a status flip, because every
  prune records what it cut from (below). Splitting an over-broad decision is these rules applied
  together — nothing is deleted and no node loses its history.
- **Prune restore points** (§3): a prune line now opens with the status it cut from —
  `Pruned from hardened: <reason> (YYYY-MM-DD)`. §3 called pruning reversible from the start, but
  nothing recorded *what to reverse to*, so the promise was only executable by reading git.
  `wiki-lint.py` reports the gap as `prune_without_restore_point` (warning; a pre-1.0.0 scope has no
  pruned nodes, so it can never fire retroactively).
- **`--include-terminal`** on `boundary-score.py`: the frontier now **excludes `deprecated` and
  `pruned` pages** by default, and this flag brings them back for auditing. They stay scoreable — a
  live node's link to one is still a real out-edge — they just leave the ranking. Without this a
  prune, which bumps `updated`, put the just-cut branch at `recency_weight` 1.0: the top of the very
  frontier the cut removed it from, and the autonomous loop auto-picks frontier-top.
- **`serves:`** (§2, optional): the decision IDs a node bears on — the test being *would flipping
  this change which way that decision goes?*, not *is this topically related?*. Drives target
  selection, verification depth, pruning, and the §7 counters. Absent = unassigned, which is a prune
  candidate, not an error (`unassigned_claims`, warning). `unknown_serves_target` catches IDs that
  resolve to no declared decision.
- **`status: pruned`** (§3): a terminal status for a node that bears on no open decision, kept
  **distinct from `deprecated`** — a pruned node may be correct, well-sourced and high-generation; it
  simply stopped mattering. Body stays verbatim plus a one-line reason, generation intact, inbound
  links resolving, and it is **reversible** if the decision reopens. Same graph-exit exemptions as
  `deprecated` (orphan check, node-body hygiene) and its own census bucket.
- **Verification depth tiers** (§5.1): **full** — all three lenses, ≥2/3, for nodes load-bearing for
  an open decision; **single** — one lens derived from `evidence_class` (`literature`→evidence,
  `field`→reproducibility, `design`→coherence) for nodes that serve a decision without being
  load-bearing; **none** — not judged at all for unbound nodes, which become prune candidates. A
  single-lens pass earns currency and a refreshed `last_challenged` but **no generation**, and cannot
  open the `hardened` gate — so a generation still means "survived the full three-lens pass" and the
  cheap tier cannot inflate it. Refuters are never told their depth: a lens that knows its verdict is
  decisive judges differently.
- **Prune sweep** (§4 Phase C, every session, before Phase D spends anything): reports — never
  auto-applies — nodes that are unassigned, whose served decisions are all `settled`, or whose branch
  an absorbed design decision collapsed. `reharm:critique` owns the ruling and offers *bind to a
  decision* alongside *prune*, since a missing binding is usually a gap rather than a dead branch.
  Nodes bound to a `superseded` decision are deliberately **not** on this batch — they go to the
  re-binding queue, because cutting them would delete branches for a question that was replaced
  rather than answered. The autonomous loop auto-applies neither.
- **Decision counters** (§7, eval schema v3): `decisions_settled` and `branches_pruned` as the
  primary progress signals, plus a **third `change-strategy` trigger** — three sessions in a row with
  generation progress but zero decision movement. That is the exact failure this release exists to
  catch, and it reads as healthy under every other check.
- **`--serves <ID>`** on `boundary-score.py`, plus `serves` exposed per JSON row: Phase B asks for the
  frontier *inside* one decision. Relevance is a **filter, not a weight** — scores are byte-identical
  to the unfiltered run, so the existing formula tests still hold.
- **`## Decision movement`** and **`## Pruned`** sections plus a `decision:` frontmatter key in the
  §11.1 session report; a **Decisions** table and a `Serves` column in the §11.2 index template.
- **`no-decisions`** STOP reason for the autonomous loop — a clean stop, not a failure. The loop
  never writes or settles a decision: one that invents its own goals optimizes whatever it finds.
- **A mashup inherits its donors' state instead of laundering it** (§2, `modal-interchange`):
  `confidence` is capped by the weakest premise it leans on, borrowed ones included (§14's floor rule
  one level down); a load-bearing donor still below `developing` in its own scope is a **stated
  limit** in `## Objections & Limits`; and the §3 `developing → hardened` gate does not open while
  such a premise is unverified at home. Verification depth is computed per node (§5.1), so the §5
  lenses judge a mashup's own conclusion and never re-judge its imports — without this a mashup could
  reach `hardened` on top of an assertion no refuter has ever seen. Minting stays free and early
  borrowing stays encouraged: the cost lands at the gate, where every other quality cost lands, and
  the limit is *current* — Phase A retires it the session the donor's promotion arrives.
- **Borrowed drift is absorbed in both directions** (§2, §4 Phase A). A donor promotion, survived
  challenge, or gained generation retires the inherited-premise limit and re-checks the confidence
  floor. §2/§4 previously enumerated only demotion, deprecation and revision — all bad news — so the
  one direction that recovers the benefit of borrowing early was invisible to an implementation
  reading those lists. `pruned` is now named in that list too, as drift of its own kind: the premise
  was not refuted, it stopped mattering to its own scope, so nobody maintains or re-verifies it.
- **`donor_decision:`** (§2, optional `borrowed:` subkey): which decision the donor served and, once
  that decision is `settled` or `superseded`, which way it went. A ruling that went **against** the
  direction borrowed is the drift that matters most and the only one a status comparison cannot
  express. `validate_borrowed` ignores unknown subkeys, so existing snapshots stay valid unchanged.

### Changed

- **Atomization is decision-gated** (§1, `reharm:root`, `per-source.md`): a source becomes claims only
  where it bears on a declared decision; everything else stays on the `sources/` page, cited and
  searchable and free. The per-source caps (15, or 3 for field-origin) are now **backstops, not
  targets** — hitting one signals the gate was skipped. Subs receive the open-decision rows verbatim
  and report `kept_on_source_page`, which is the evidence the gate ran. `root` asks for the decisions
  when scaffolding a scope, and reports honestly when none are declared instead of falling back
  silently.
- **`reharm:pushing` cascade reordered** on one principle: *realizing value already earned, or
  lowering the cost of every later session, outranks adding work.* The answerable decision and the
  prune sweep now sit **above** momentum, and so do both stagnation verdicts. This fixes a real
  starvation bug, not just a philosophical one: momentum was row 7 and fires in every living scope
  (seed/developing nodes re-verify every session), so synthesis, both stagnation verdicts, and
  modal-interchange were unreachable in the autonomous loop, which takes the cascade's first match —
  the skill's own text described the starvation while leaving synthesis below it.
- **Re-judging is capped at one round** per node per session (§5.3). A node still collapsing after it
  keeps its generation, keeps the residual objection, and files the unresolved part as a question. A
  claim mixing a true part with a false one could otherwise absorb-and-revise indefinitely, each
  round costing a full re-spawn while the decision waited.
- **Nodes bearing on no open decision leave the re-verification calendar** (§3). Without this, a scope
  that atomized 60 assertions owes 60 re-verifications a session forever regardless of how few any
  decision rests on.
- **Node bodies may carry conditional recommendations** (§2). *"At ≤65B use 8-bit Adam"* is an
  assertion — falsifiable, refutable, bound-able by field evidence — and it is the most useful thing
  a claim can say. Only *plans* ("the next step is…") stay banned, for the original mechanical reason:
  they have no truth value and never expire. The linter already targeted plan phrasing only; the prose
  no longer reads as a ban on actionable content.
- **`reharm:ensemble` runs when the decision is takeable**, not at a census threshold (§14). Its
  identity (`question:`) may be a declared decision ID; it skips `pruned`/`deprecated` nodes; and it
  never settles a decision itself — that is the owner's ruling via `critique`.
- **Search is decision-aligned** (§6.1): a decision angle runs first and can end the search early;
  the refutation / independent-source / counterexample angles are for full-depth targets, and a
  single-depth target runs the decision angle only.
- `reharm:modal-interchange` files a crossover that serves no open decision as a `questions/` entry
  instead of minting a mashup; `reharm:experiment-design` starts from the declared decision and notes
  the gate is now scope-wide; `reharm:loop-setup` refuses to start a loop on a scope with no open
  decision, validating at the boundary rather than after N ticks.
- **Magnitudes do not cross domains, only forms do** (`modal-interchange`, `evidence_class`):
  `literature` stands when the borrowed conclusion *is* the form — an axis, a mechanism, an asymmetry
  — and both sides document it; declare `field` when the conclusion turns on a rate or a size that
  exists only in the requesting scope, because the borrowed half cannot supply it.
- The autonomous loop resolves an active decision every tick (closest-to-answerable, tie → lowest ID)
  and **auto-prunes conservatively**: never an unassigned node, whose counts go to the ledger as
  `needs_binding` for a human.
- README (EN/KO), `docs/SKILLS.md` (EN/KO), both loop guides, all eight command descriptions, the
  scope template, and both manifests reframed from "hardening what you know" to settling decisions.
  The "two guarantees" section is now three: the added one is that `pruned` is not `deprecated`.

### Fixed

- `EVOLUTION.md` §3 listed the experiment lifecycle without `retired` (added in 0.15.0), and
  `experiment-design` cited `§5.5` for the prospective reproducibility lens, which is `§5.6`.
- §4 Phase D granted `generation +1` on any survival, contradicting §5.1's rule that only a
  full-depth pass earns one. Since the skills defer to `EVOLUTION.md` on conflict and §4 is the
  procedure an agent follows step by step, that bullet alone would have let the cheap single-lens
  tier inflate generations — defeating the guarantee this release is built on. It now qualifies the
  gain with **at full depth only** and points at the report's depth marks as the promotion evidence,
  since `challenges_survived` counts both depths.
- §4 Phase B told the session to record the active decision in `## Targets & Why`, a section §11.1
  had renamed to `## Decision & Targets`.
- A decision ID declared twice put the same ID in both the `open` and `settled` lists and
  double-counted `declared`. The first row now wins and the repeat is reported
  (`duplicate_decision_id`), which is also the ID-reuse signal.
- `boundary-score.py --page X --serves D` reported `no scoreable page matches 'X'` when X existed but
  did not serve D, which reads as "no such page". The message now names the decision it searched in.
- **The decision-table parser honoured its own safety rule in only one dimension.** §1 reads an
  unrecognized *status* as `open`, because retiring a decision makes every node serving it bear on no
  open decision — which §5.1 reads as depth `none` and §4 Phase C as a prune candidate. The row regex
  did not extend that reading to a row's *shape*: a fourth column, a qualifier after the status word
  (`open (2026-07 재확인)`), an escaped pipe in the decision text, or `and` in place of `&` in the
  heading each dropped the row and silently retired its decision. In a mixed table that also meant
  `decisions.open` understated what the scope was steering by, so the autonomous loop would pick a
  different active decision and never work on the lost one. Rows are now split on unescaped pipes with
  extra columns ignored and the status read by its first word; a row whose first cell is `D<digits>`
  always declares its decision, and anything still unreadable is reported as `unparsed_decision_rows`
  (warning) instead of dropped — including decision-shaped rows found under no recognized heading,
  the one case where "unconfigured" and "misread" were indistinguishable.
- **The `developing → hardened` gate lost its machine-checkable evidence.** Making
  `challenges_survived` count both verification depths (§5.1) left the gate's "≥1 full-depth pass"
  condition witnessed only by prose in the E#### report's `## Verdicts` marks. The optional
  `full_depth_challenges:` counter (§2) restores it: §4 Phase D increments it at full depth only, and
  `wiki-lint.py` reports a node at `hardened` or above carrying it at 0 as `gate_without_full_depth`.
  Absent means a node minted before the key existed, so nothing is asserted and no pre-1.0.0 scope is
  affected — the check distinguishes "untracked" from "zero".
- **§7's third `change-strategy` trigger contradicted its own absent-counter rule.** With "a counter
  absent from an older row reads as 0", a v2 trail satisfies `Σ decisions_settled == 0` and
  `Σ branches_pruned == 0` automatically, so any generation progress fired the trigger — the opposite
  of the promise one bullet later that "a v2 trail cannot trigger the new change-strategy case". A
  healthy pre-1.0.0 scope's first 1.0.0 session would have been told it was stagnating. The trigger now
  evaluates only when all three trailing rows actually carry the decision counters, which is the one
  deliberate exception to absent-reads-as-0: an untracked counter is unmeasured, not measured at zero.
- **Borrowed drift never cleared — it latched.** Phase A compared each donor's current state against
  the `borrowed:` snapshot and absorbed the difference as an objection, but nothing ever updated the
  snapshot, so the comparison kept firing after the work was done. `reharm:pushing` row 5 fires on
  borrowed drift and outranks synthesis, the prune sweep and momentum, and the autonomous loop takes
  the cascade's first match — so one donor demotion would pin an unattended loop on integrity work
  already finished. This is the long-run default, not an edge case: donors keep evolving, so a
  `gen_at_mint` mismatch is where every scope holding a mashup ends up. Absorbing now **re-stamps the
  entry** (§2) to the donor's state at absorption, and the mint-time values move to the E#### report,
  where the history belongs. The snapshot is a baseline, not a history.
- **`reharm:modal-interchange` finished lint-dirty by construction.** A fresh mashup only points
  outward and `index.md` is not a node dir, so it had zero inbound links: steps 1–4 produced orphans —
  which breaks `clean`, sending `pushing` to row 4, structural debt, right past the node just minted —
  plus the donor wikilinks sitting in `unresolved_external`. Both are one line: the skill now wires the
  mashup into the `supports:` of the scope-A claim it synthesizes, and declares the donor stems in the
  scope `CLAUDE.md` allowlist so cross-scope citations read as deliberate (`allowed_external`).
- **`wiki-lint.py` crashed on the malformed input it exists to report.** `full_depth_challenges:`
  written with nothing after it parses as an empty **list**, not a string, and
  `check_gate_full_depth`'s guard skipped only `None` and non-digit *strings* — so the list reached
  `int([])` and took the whole run down. One malformed node therefore produced no report at all: no
  `--json` for Phase E.3, nothing for `pushing` to rank, nothing for the loop to read. The frontmatter
  check missed the same value for the same reason (`isinstance(val, str) and not val.isdigit()` — a
  list is not a `str`), leaving it neither missing nor invalid. All three int keys now report an
  unreadable count as a frontmatter error whatever shape it parsed into, and the gate check reads only
  a readable digit string: an unreadable count is **not** a zero — reading it as one would report
  `gate_without_full_depth` against a node that may well have earned its promotion, the same
  "untracked is not zero" distinction §2 already makes for an absent key.
- **The two scripts disagreed on bare `serves: D1, D2`.** `wiki-lint.py`'s `parse_list_entries` split
  it on the comma; `boundary-score.py`'s `parse_list_key` returned the single ID `"D1, D2"`. The
  failure was silent and the wrong way round — the linter called the node properly bound while it
  dropped out of the frontier of *every* decision it named, so Phase B never targeted it and §5.1 read
  it as unbound: depth `none`, prune candidate. Two scripts reading the same key now split it the same
  way.

## [0.15.0] — 2026-07-27

**A pre-registration can outlive the decision it served.** A live scope retired a field experiment
after tracing why it kept resurfacing as "the next step" three synthesis rounds in a row: an owner
decision had, five days earlier, collapsed the branch the experiment existed to resolve, and every
remaining outcome mapped to a wiki-internal relabel (`evergreen gate opens`, `scope narrows`) rather
than to any action. Two gaps made that invisible. The §12 testability gate asks whether the *claim*
is empirically testable — never whether the *result* changes anything — so a decision-free run clears
it. And nothing re-checks a pre-registration when an upstream decision lands, while §4's no-post-hoc-
redefinition rule (correctly) freezes the design record, leaving it unable to notice its own
obsolescence. A third gap explained the propagation: the stale plan lived in a **claim body**, and
because `reharm:ensemble` reads node bodies as raw material, it was copied into the deliverable, then
into `hot.md`, then re-read by the next synthesis — prose citing prose, a loop no `status` field
touches. All changes additive; legacy nodes and existing pre-registrations stay valid.

### Added

- **`## Decision at stake`** (§2, §12 — required on new `type: experiment` nodes): one line for
  CONFIRM, one for REFUTE, each naming what differs **outside the wiki**. The rows must differ, and
  a maturity label is not a decision — "the evergreen gate opens" fails the gate. `experiment-design`
  runs this as step 3, *before* the testability gate, and redirects to `reharmonization` when both
  branches collapse to one outcome. The two gates are independent: one is about the decision context,
  the other about the claim, and a proposal must clear both.
- **Design-decision sweep** (§4 Phase C, `reharmonization`): absorbing owner material from
  `.raw/design-decisions/` now carries a mandatory side-effect step — re-read every non-`retired`
  experiment's `## Decision at stake` and report those whose branches this decision just collapsed.
  Reports candidates; never auto-retires (Phase B spirit).
- **`status: retired`** for experiments (§2): the decision died, not the run — distinct from
  `abandoned` (a run that produced nothing usable). Requires a pointer to the deciding source and a
  re-open condition; the design record stays verbatim. An already-`imported` experiment whose *re-run*
  is retired keeps `imported` and carries a banner: the node is not what gets retired, the queued
  re-run is.
- **Node-body hygiene rule** (§2) + **`forward_looking_in_node_body`** lint warning: `claim`/`mashup`
  bodies assert what is known; plans belong in `hot.md`, the deliverable's next-steps, or
  `questions/`. Plans expire when a decision lands, but claims carry no expiry, so a parked plan
  survives every cadence check. Quoted and backticked spans are stripped before matching, so a merge
  record citing the line it just retired does not trip the check.

- **`experiment_missing_decision_at_stake`** lint warning: a `planned`/`running` experiment with no
  `## Decision at stake` section. Scoped to live nodes so the rule is additive — pre-registrations
  written before the gate already ran, and §4 forbids editing a frozen design record. Warning, not
  clean-breaking: whether a named decision is *real* is a judgement the gate makes with the user.

Tests: `test_wiki_lint.py` 40 → 55 (+15); suite 47 → 62.

### Fixed

- `wiki-lint.py` now reports **file-relative** line numbers for body findings (`body_offset` on the
  page record); previously body-relative numbers would have pointed into the frontmatter.

## [0.14.0] — 2026-07-20

**Density: practical conclusions stop drowning in the record of their own verification.** Live-wiki
operation (10 days, 26 sessions, 69 nodes) surfaced the pattern: the §8 layering — results in nodes,
process in reports — was declared but nowhere enforced. Refuter narratives piled up in
`## Objections & Limits` until they matched the body in volume (133 vs 141 non-empty lines across
one scope's claims), one experiment report re-atomized into nine sibling seeds, a single maturity
ladder priced every claim in peer-review currency (hardened 4 / evergreen 0 after 26 sessions), and
the deliverable's global-min confidence floor stamped a decisive answer "low". Protocol v0.6 → v0.7.
Every change is additive — legacy nodes stay valid with no migration (absent `evidence_class` =
`literature`, the old behavior).

### Added

- **`evidence_class: literature | field | design`** (§2, optional): the developing→hardened gate now
  trades in the claim's own currency (§3) — independent sources for `literature`; **replication**
  (≥2 `## Field Evidence` entries under materially different conditions) for `field` facts measured
  on the scope's own data, for which an independent external source often cannot exist; an adoption
  record for `design` decisions, which also sit outside the decay calendar. A `field` claim reaching
  `hardened` already holds the evergreen entry count — only the §3 reproducibility residue remains —
  and `modal-interchange` stamps the class at mashup mint by the mashup's own verification path
  (donor class is not inherited). `wiki-lint.py` validates the enum when present (+2 tests, 40 in
  `test_wiki_lint.py`).
- **critique merge verdict**: inert seeds (3+ sessions, zero challenges) surface in the backlog as
  merge candidates; a merged claim folds into its parent (sources unioned, assertion absorbed) and
  keeps a one-line pointer body under `status: deprecated` — §3's never-delete holds, inbound
  wikilinks keep resolving. A contradiction pair is adjudicated, never merged.

### Changed

- **`## Objections & Limits` is the current set, not an archive** (§2, §4 Phase D): active boundary
  conditions only, ≤2 lines each; absorbing a refutation *rewrites* the section. Resolved
  objections, refuter narratives, and adjudication dates live in the E#### report and git (§8) —
  relocation, never loss.
- **Field-origin sources atomize conservatively** (§1; root + per-source): the `sources/` page owns
  the run detail (metrics, parameters, per-hypothesis outcomes with conditions); ≤3 draft claims per
  report, decision-changing findings only — the rest reaches the wiki as `## Field Evidence` on the
  claims the run served, never as freestanding nodes.
- **E#### report length discipline** (§11.1): target ≤40 lines — mutations ≤2 lines per target,
  verdicts one line per node with reason clauses only for refuted lenses and re-judgings (that
  clause is the archive of what the node compresses away), promotions one line each; `log.md`
  entries are exactly one line.
- **Deliverable floor = weakest *verdict-changing* claim** (§14; ensemble): load-bearing is defined
  as "negating it would change a verdict sentence" — exactly the `## What would change this
  conclusion` set; background citations never set the floor; multi-axis answers may state per-axis
  floors. `## Answer` opens with a three-line bottom line (verdict · condition · next action) a
  practitioner can act on alone.
- **pushing reads `evidence_class`** (rows 5–6): a field-class `developing` claim short of the
  replication currency routes to experiment-design — more searching cannot replicate a measurement;
  the §13 deep-research escalation signal narrows to literature-class claims.

## [0.13.0] — 2026-07-15

**Experiments stop starving behind the frontier, and get a real executor.** Two changes born from
live-wiki operation. First, pushing's cascade no longer lets the always-on frontier/cadence signals
starve a `hardened` claim waiting at the evergreen gate: the experiment row (and the deep-research
row behind it, per EVOLUTION.md §13's "right after the §12 experiment rule" placement) now sits
**above** the momentum row. An experiment recommendation is fire-and-return — momentum loses one
step, not throughput. Second, the loop's inline self-authored `run.sh` default runner grows into
`templates/runner-worker.md`: an isolated background sub-agent that operationalizes (dry-run first)
and executes the pre-registration in the code workspace — the plugin's third worker-doc pattern,
after `per-source.md` and `refuter.md`.

### Added

- **`templates/runner-worker.md`** — the OPERATIONALIZE + EXECUTE worker doc (§12 layers 2–3): reads
  the pre-registration node, dry-runs the run before the real one (the validation the DESIGN layer
  cannot do), executes under the pre-registered Conditions, and writes exactly one report — or a
  *blocked* report when the goal cannot be operationalized — to `.raw/experiments-results/`. It never
  touches the wiki, never adjudicates the claim, and never sees the session's mutation narrative
  (§5 isolation applied to execution).

### Changed

- **pushing cascade reordered** (`skills/pushing/SKILL.md`): the old row 4 is split. An **integrity**
  row (last eval `pass:false` / borrowed-snapshot drift) stays above experiments — freezing a
  CONFIRM/REFUTE criterion on top of an unsound last session would pre-register the wrong
  formulation. The **momentum** row (positive frontier / §3 cadence) moves **below** the experiment
  and deep-research rows. The ordering rationale is recorded under the table; the
  one-live-experiment-per-claim rule keeps the experiment row from monopolizing.
- **experiment-design records the runner lane at design time** (`skills/experiment-design/SKILL.md`):
  `runner:` is now always recorded — the scope `CLAUDE.md` §6 entry point when set, else the absolute
  path of the plugin's default runner-worker — and `## Handoff` carries the matching launch step
  (external command, or the default-runner spawn instruction with the absolute paths a sub needs).
  Recording an entry point is still DESIGN (§12: recorded, never inferred); nothing is executed.
- **loop ACT step b launches a runner sub-agent** (`templates/loop.md`): replaces the inline
  `run.sh` DEFAULT RUNNER. A worker-doc entry point (`.md`) spawns one isolated background sub-agent
  with inline absolute paths; a command entry point launches as before. A goal that cannot be
  operationalized now lands as a *blocked* report in the sink (a later Phase C imports it as
  `abandoned`, back to a human) instead of a pre-launch judgement inside the loop session. Fresh
  pre-registrations normally pass GATE 3 because the design skill records the lane; older nodes are
  refreshed by re-running the design step.
- Docs synced to the runner-worker lane: `skills/loop-setup/SKILL.md` (gate pre-check wording),
  `templates/loop.guide.md` / `templates/loop.guide.ko.md`, `README.md` / `README.ko.md`,
  `docs/SKILLS.md` / `docs/SKILLS.ko.md`, `templates/SCOPE_CLAUDE.md` (runner toggle: blank now
  means the default runner-worker, recorded per node), `commands/experiment-design.md`.

## [0.12.2] — 2026-07-13

**Loops terminate explicitly — `Esc` is gone from the stop guidance.** Building on 0.12.1: the docs
no longer tell anyone to press `Esc` to stop a loop, and the early-stop instruction is no longer
forked by mode. A loop ends itself explicitly — dynamic stops re-arming its wakeup, interval
CronDeletes its own recurring job — and to stop early you just tell the loop to stop. From the user's
side there is one mode-agnostic line and no key to press.

### Changed

- **Removed every `Esc` reference from the loop docs** (`templates/loop.md`, `templates/loop.guide.md`,
  `templates/loop.guide.ko.md`, `skills/loop-setup/SKILL.md`, `README.md`, `README.ko.md`,
  `docs/SKILLS.md`, `docs/SKILLS.ko.md`) and unified the early-stop instruction to a single "tell the
  loop to stop; it terminates explicitly" line. The internal termination mechanics (not re-arming /
  CronDelete) are unchanged — only the user-facing guidance is simplified.

## [0.12.1] — 2026-07-13

**Fix: `Esc` is not a stop mechanism for interval loops.** The loop docs listed `Esc` as a way to
end a run, but that only holds for **dynamic** mode (bare `/loop`), where `Esc` clears the pending
`ScheduleWakeup`. In **interval** mode (`/loop <cadence>`) the run is a backend-registered cron job
that fires independently of the session — `Esc` interrupts only the current tick, and the cron
re-fires on schedule. The one true terminator there is `CronDelete` (or the 7-day expiry). Verified
against the Claude Code scheduled-tasks docs.

### Fixed

- **Corrected the `Esc`-stops-the-loop claim across the loop docs** (`templates/loop.md`,
  `templates/loop.guide.md`, `templates/loop.guide.ko.md`, `skills/loop-setup/SKILL.md`). Every
  interval-mode terminator that read "until `Esc` / 7-day expiry" now names `CronDelete` (or "cancel
  by job ID") as the actual stop and demotes `Esc` to "skips the current tick only." The general
  "Stop any time with `Esc`" lines are split by mode: `Esc` for dynamic, `CronDelete` for interval.
  The wizard close-out message (`loop-setup`) carries the same correction.

## [0.12.0] — 2026-07-13

**One command to a running loop + experiments that work out of the box.** The eighth skill —
`reharm:loop-setup` — collapses "copy the template, fill CONFIG by hand, run `/loop`" into a single
interactive command, and the loop template gains a DEFAULT RUNNER so `RUN_EXPERIMENTS: yes` no
longer dead-ends on a scope whose code workspace is empty.

### Added

- **`reharm:loop-setup` — autonomous-loop wizard** (`skills/loop-setup/SKILL.md` + the
  `commands/loop-setup.md` dispatcher for `/reharm:loop-setup`). Detects the scope (`.raw/` +
  `wiki/` scan), derives the mechanical CONFIG fields (LEDGER path, MAX_TARGETS, STOP_ON) without
  asking, interviews only the real decisions (MAX_ITERS, RUN_EXPERIMENTS, SIBLING_SCOPE, dynamic vs
  interval), pre-validates the experiment gate **before the first tick**, writes `.claude/loop.md`
  from the plugin template (CONFIG placeholders only — the contract ships verbatim), and then
  starts the native `/loop` in the same invocation via the Skill tool (empty args → dynamic;
  cadence-only args → interval). Ends with a one-tick smoke-check. Never overwrites an existing
  loop.md without showing the CONFIG diff; a fresh ledger lock stops it.
- **`templates/loop.md` — DEFAULT RUNNER** (ACT step b). The manual protocol records a runner entry
  point and never infers one (EVOLUTION.md §12), so a blank `runner:` under the unattended loop
  meant a guaranteed `exec-blocked`. Now, when `RUN_EXPERIMENTS: yes` and the workspace path exists
  but no entry point is set, the loop operationalizes the pre-registration itself: it writes a
  self-contained script to `<workspace>/.reharm-runner/<node-stem>/`, records that path in the
  node's `runner:` **before** launching (§12's recorded-never-inferred audit rule holds), and fires
  it in the background. Goals the workspace cannot serve (missing data/hardware/credentials) still
  stop at `exec-blocked`. Protocol (EVOLUTION.md) and the experiment-design skill are unchanged —
  the fallback lives only in the loop template, where the delegated-authority override already lives.

### Changed

- **Guides (EN/KO)** — experiment section reworked around the default runner ("an empty workspace
  still works"); compact section now states that auto-compact is on by default
  (`autoCompactEnabled`), runs inside each turn's query pipeline (an over-threshold tick compacts
  itself unattended), and that forcing a compact every tick is an anti-pattern (lossy + breaks the
  cached prompt prefix).
- **READMEs (EN/KO), `docs/SKILLS.md`/`SKILLS.ko.md`** — `/reharm:loop-setup` documented as the
  quickest path to a running loop; skill count updated (seven evolution skills + one wizard).

### Migration

- **Existing wikis/scopes: none needed.** EVOLUTION.md, the seven evolution skills, the lint/score
  scripts, the node schema, the ledger JSONL format, and the lock protocol are all unchanged across
  0.11.0–0.12.0 (verified by diff). Ledgers keep counting; nodes are untouched.
- **The one artifact that can go stale is a hand-copied `.claude/loop.md`** from ≤ 0.10.x — it
  still runs (dynamic mode), but predates interval mode, the mode-branching step 6, and the DEFAULT
  RUNNER. Refresh it by re-running `/reharm:loop-setup`: the wizard detects the older body, keeps
  your CONFIG, and rewrites the rest from the current template. The file is a point-in-time copy
  owned by the research project — plugin upgrades never touch it, so this refresh is always an
  explicit step, never automatic.

## [0.11.0] — 2026-07-13

**Autonomous loop: interval mode + clearer contract.** Review-driven release; no skill or protocol
changes. Re-verified the native `/loop` internals on Claude Code 2.1.207: an interval-only
`/loop 2h` now also reads `.claude/loop.md` (via a dedicated `<<loop.md>>` cron sentinel,
re-expanded from disk each fire), and a cron loop can end itself by `CronDelete`-ing its own job —
so the old "dynamic-only, an interval can't stop itself" rationale no longer holds as an absolute.

### Added

- **`templates/loop.md` — interval mode** (`/loop 2h`, interval ONLY — a prompt would bypass the
  file). Step 6 NEXT now branches by invocation mode, detected from the firing's own text: dynamic
  → re-arm `ScheduleWakeup` with `<<loop.md-dynamic>>` (omit to end, fail-safe); interval → do
  nothing to continue (the cron re-fires), `CronList` + `CronDelete` the loop's job to end
  (fail-open: a missed delete keeps firing no-op STOP ticks until `Esc` / 7-day expiry). Dynamic
  stays the recommended default. `MAX_ITERS` / `STOP_ON` are enforced in both modes.
- **Guides — "Compacting mid-run is safe (`/clear` is not)"** (`loop.guide.md` /
  `loop.guide.ko.md`): the schedule lives in the CLI process, not the context; the runtime resets
  its delivered-marker on compaction so the next firing re-feeds the full loop.md; state recovers
  from the ledger tail. Verified in the 2.1.207 bundle (compact cleanup calls
  `resetAutonomousLoopDelivered`).

### Changed

- **Experiment gate rewritten as "one switch, two prerequisites"** (template ACT step b + both
  guides): `RUN_EXPERIMENTS` is the only knob you set; the runner entry point and the
  code-workspace path are auto-checked scope facts. Same 3-AND semantics, no behavior change —
  the presentation made all three look like user decisions.
- **READMEs (EN/KO)** — the "dynamic-only, don't pass an interval" paragraphs replaced with the
  two-mode contract (dynamic recommended, interval supported with its fail-open caveat) plus the
  compact-vs-clear rule.

## [0.10.0] — 2026-07-02

**`reharm:ensemble`** (protocol **v0.5 → v0.6**): the loop finally gets an *exit*. A scope can
reach a fully hardened core and still have nowhere the answer actually lives (field-evidenced: a
central question sat answered-in-pieces across 10 hardened nodes with no synthesis outlet). The
seventh skill assembles what survived into one citable deliverable — and the deliverable is
deliberately **not** a knowledge node.

### Added

- **`reharm:ensemble` — answer synthesis** (`skills/ensemble/SKILL.md` + the `commands/ensemble.md`
  0.4.1-style wrapper for `/reharm:ensemble`). Fix the question (user-confirmed — it is the
  deliverable's identity) → collect the bearing claims/mashups **read-only** → synthesize
  `wiki/deliverables/<question-slug>.md`: an `## Answer` whose every load-bearing sentence carries
  an inline `[[node]] (status · confidence · generation)` snapshot, `## Load-bearing seeds` (the
  immature nodes the answer leans on, listed not hidden), `## Open caveats`, and
  `## What would change this conclusion`. A **confidence propagation header** under the H1 names
  the weakest load-bearing claim and sets the deliverable's confidence to that floor — derived,
  never asserted. Update-in-place (git owns versions, §8); **node states are invariant** — the
  skill writes only `deliverables/` plus the index/hot/log close-out.
- **`EVOLUTION.md` §14 + §2 `type: deliverable`** — a non-evolving node kind (required keys:
  `type`/`title`/`created`/`updated`/`question`; evolution mechanics omitted by design, like
  `experiment`). §1 tree gains `wiki/deliverables/`; §11.2 gains a Deliverables index table
  (outside the maturity census).

### Changed

- **`wiki-lint.py`** scans `wiki/deliverables/` and validates the §2 deliverable keys;
  `deliverable` joins the type enum. **`boundary-score.py`** adds `deliverable` to
  `EXCLUDE_TYPES` — snapshots never skew the frontier graph.
- **`reharm:pushing`** — new cascade rule (before the modal-interchange rule): ≥5 nodes at
  `hardened`-or-above with the central question's deliverable absent or stale (`updated` predating
  the newest `E####.md`) → recommend `ensemble`. Gather-state reads the deliverable lane.
- **`templates/loop.md`** — `ensemble` joins the JUDGE R-set and ACT list (safe to automate:
  add-only, update-in-place, node states untouched; the question is auto-picked from the scope's
  central question per DECISION POLICY). Guides (EN/KO) synced — the loop now drives seven skills.
- **`plugin.json` / `marketplace.json` descriptions** list the seventh skill; **README (EN/KO)**
  gain the skill row, the `deliverables/` tree entry, and a walkthrough step ⑦.

## [0.9.0] — 2026-07-02

Reinforcement + question-driven research (protocol **v0.4 → v0.5**): the ambiguous backlog gets a
batch triage and an aging path, cross-scope borrowings get a drift baseline, the autonomous loop
gets a target cap, and a new **Deep Research Bridge** (§13) gives stuck evidence a deep-research
escape hatch — manual-only, gated by a scope toggle. Additive-only; legacy question statuses and
legacy result lanes stay valid.

### Added

- **`EVOLUTION.md` §13 — Deep Research Bridge.** The §12 sibling for the *evidence* gate
  (`developing → hardened`): DESIGN (flip a question node to `status: escalated` + an
  `## Escalation` block answering "what would change our mind?") → EXECUTE (the external tool named
  by the scope `CLAUDE.md` `Research escalation:` toggle — unset keeps the bridge closed) → RETURN
  (`.raw/deep-research/` → `reharm:root`, with the report's `sources/` page recorded
  `origin: secondary` + `derived_from:` ancestry). Manual-only in v1: `reharm:pushing` gains a
  cascade rule (after the experiment rule) recommending escalation for a `developing` claim with no
  new independent source for ≥2 sessions or an `open` question stalled ≥4 sessions; the autonomous
  loop template explicitly skips that row.
- **Question lifecycle (§2)** — `wiki/questions/` pages get their own enum:
  `status: open | answered | escalated | archived`, never the maturity ladder. Legacy pages
  carrying maturity values stay valid — `wiki-lint.py` reports them as non-breaking
  `legacy_question_status` warnings.
- **Source independence metadata (§2)** — `sources/` pages may carry `origin: primary|secondary`
  and `derived_from:` (wikilinks to the primaries a secondary digests). The per-source root worker
  records them; the refuter's evidence lens treats overlapping `derived_from` chains as
  **non-independent** (they cannot jointly satisfy the ≥2-independent-sources gate); lint
  validates the `origin` enum.
- **`borrowed:` snapshots on cross-scope mashups (§2)** — `reharm:modal-interchange` mints one
  entry per donor node (`node` / `scope` / `status_at_mint` / `gen_at_mint` / `date`);
  `reharm:reharmonization` Phase A compares the donor's current state against the snapshot and
  absorbs drift as a new objection; `reharm:pushing` surfaces drift as a reharmonization trigger;
  `wiki-lint.py` validates the subkeys (its stdlib frontmatter parser now reads one-level
  `- key: val` mapping lists).
- **External-wikilink allowlist** — a scope `CLAUDE.md` `Allowed external wikilinks:` toggle;
  matching stems are reported by lint under a new `allowed_external` count instead of
  `unresolved_external`, so deliberate vault/cross-scope citations stop reading as standing noise.
  The parser strips the template's inline HTML comments (caught against a live scope: a
  `<!-- … -->` annotation on the toggle line silently defeated every match).
- **`boundary-score.py --json` rows expose `status` / `generation` / `challenges_survived` /
  `sources_count`** — the evidence-gate surface pushing's escalation signal reads without
  re-opening node files.

### Changed

- **`reharm:critique` — batch triage + aging.** Themed bundles are adjudicated in at most two
  multiSelect passes (promote — including *escalate* per §13 when the toggle is set — then archive;
  unpicked = hold), while genuinely ambiguous single items keep the one-at-a-time interview. Open
  questions untouched for ≥4 sessions are proposed as **one** batch-archive question — user-picked
  only, never auto-archived. "Verdicts never raise `generation`" unchanged.
- **`reharm:modal-interchange` — staged reconnaissance.** Between the hot/index pass and the
  drill-down, a new frontmatter sweep scans *every* claim/mashup's frontmatter + first body line in
  both scopes (grep-cheap), making the shortlist evidence-based; the full-read drill-down is capped
  at 5 pages.
- **`templates/loop.md` — `MAX_TARGETS` (default 2)** caps how many nodes one unattended
  reharmonization iteration may auto-pick in Phase B (excess waits for the next tick), the ledger
  line gains a `targets` field naming the nodes each iteration touched, and the DECISION POLICY
  never auto-takes the §13 escalation row. Guides (EN/KO) synced. **`EVOLUTION.md` §3** caps the
  Phase B decay-candidate list at the top 5 seed/developing nodes by longest cadence overrun.
- **`EVOLUTION.md` §1 — result lanes are declared, not hardcoded.** The scope `CLAUDE.md` §2
  Metadata declaration is canonical; `.raw/deep-research/` joins `.raw/experiments-results/` as a
  default lane, and a declared legacy lane (e.g. pre-0.6.0 `.raw/experiments/`) stays first-class.
  `templates/SCOPE_CLAUDE.md` gains the lane declarations plus the `Research escalation:` and
  `Allowed external wikilinks:` toggles.
- **Experiment `claim:` accepts a list (§2)** — one run routinely serves several claims/questions
  at once (field-evidenced); the schema, lint, and the experiment-design skill now say so.
- **README (EN/KO)** — scope tree gains the `deep-research/` lane and the question lifecycle;
  skill-table rows for critique / modal-interchange / pushing updated; autonomous-mode safeguards
  mention `MAX_TARGETS` and the ledger `targets` field.

## [0.8.0] — 2026-07-02

The trust core (protocol **v0.3 → v0.4**): the three steering signals an autonomous or long-running
loop depends on — Phase D verdicts, the session eval, and the maturity census — stop being
in-context roleplay, hand-scored numbers, and a hand-edited line, and become structurally isolated,
counter-based, and computed. Additive-only; no scope migration required.

### Added

- **`skills/reharmonization/refuter.md` — Phase D refuters are now isolated sub-agents.** A new
  frontmatter-less worker doc (the `skills/root/per-source.md` pattern) the session spawns three of
  in parallel, one lens each (`coherence` / `evidence` / `reproducibility`). Each refuter receives
  its material **inline** — the target node verbatim, the cited `wiki/sources/` page originals
  (quote-distortion surface for the evidence lens), and per-lens extras (supports/contradicts
  neighbor conclusions; the pre-registered CONFIRM/REFUTE block when one exists) — and **never the
  session's mutation narrative**: the §1 pollution-control invariant applied to the judging side.
  Refuters are judgment-only (write nothing, fetch nothing, read nothing but `EVOLUTION.md`) and
  return the existing §5 JSON contract. `EVOLUTION.md` §5 promotes isolated parallel execution to
  the standard, moves the prompt template into refuter.md, and adds a fail-loud degraded mode: if
  spawning is unavailable, the lenses run in-context and the E#### report must record
  `refuters ran non-isolated`.
- **`wiki-lint.py` computes the maturity census** — the report JSON gains a top-level
  `status_census` (claims + mashups frontmatter aggregation) plus a non-breaking `census_drift`
  warning when the display-only `**Census:**` line in `index.md` disagrees (or is missing while
  nodes exist). `reharm:pushing` now reads `status_census` as its census signal instead of parsing
  the index line.
- **`wiki-lint.py` validates the latest session eval** — the newest `E####.eval.json` must carry a
  boolean `pass` and a `stagnation.verdict` enum (§7); a missing, unparseable, or invalid file is
  reported as non-breaking `eval_findings` warnings. Neither new check affects `clean`.

### Changed

- **`EVOLUTION.md` §7 — session eval schema v2, counter-based stagnation.** `checks` gains
  `mutations_rejected` and `new_independent_sources`; `stagnation.trailing` carries per-session
  counter rows (`generation_progress` / `mutations_rejected` / `new_seeds` /
  `new_independent_sources` / `failed_checks`) instead of scores. The verdict is computed **from
  counters only**: `reseed` = 3 trailing sessions with zero generation progress, zero new seeds,
  zero new independent sources; `change-strategy` = the same check failing 3 sessions in a row or
  3 consecutive all-mutations-rejected sessions; otherwise `continue`. `score` becomes optional,
  display-only, and derived by a fixed formula — nothing may branch on it. Motivated by field
  evidence: a healthy session that correctly rejected a bad mutation was mis-scored as a 0.45
  slump; rejected mutations are now a first-class, visible counter (healthy culling), and only a
  *streak* of them signals a strategy problem. Legacy v1 evals stay readable (only
  `pass`/`stagnation.verdict` are load-bearing).
- **`skills/reharmonization/SKILL.md` Phase D** spawns the isolated refuters (realpath-resolved
  worker doc + `EVOLUTION.md`, inline materials, parallel), re-spawns the same lens workers after a
  partial-collapse revision, and states the fail-loud degraded mode. **`templates/loop.md`**
  DECISION POLICY wording follows.

## [0.7.1] — 2026-07-02

Correctness and precision fixes to the 0.7.0 autonomous loop template, verified against the native
`/loop` implementation (decompiled Claude Code 2.1.197). No API, skill, or behavior-shape changes.

### Fixed

- **`templates/loop.md` — the dynamic reschedule now names the correct sentinel.** Step 6 said to call
  `ScheduleWakeup(prompt = the exact same /loop input)`, but a bare `/loop`'s "input" is not a sentinel:
  the runtime re-expands a loop.md-backed loop only when the wakeup carries the literal
  `<<loop.md-dynamic>>`. The template now passes that sentinel explicitly (the runtime also reminds the
  model of it each tick), so self-pacing — and therefore `MAX_ITERS` / `STOP_ON` enforcement — cannot
  silently fail on a mis-named prompt.
- **`templates/loop.md` — the per-scope lock can no longer orphan.** Every `STOP` reached after the lock
  is taken now completes `RECORD` (with `stop` set) and `UNLOCK` before ending — only `overlap` (another
  live iteration's lock) exits untouched — and the lock now carries an ISO timestamp so a lock older than
  ~1h is treated as a crashed iteration and reclaimed. Previously a stop or crash could leave
  `<ledger>.lock` behind and deadlock every future run on that scope with `STOP("overlap")`.

### Changed

- **Feature-gate caveat + smoke test (`templates/loop.guide.md` / `loop.guide.ko.md`).** Bare `/loop`
  reading `.claude/loop.md` and the dynamic `ScheduleWakeup` are behind Claude Code rollout flags; if
  either is off, `/loop` ignores loop.md or runs a single tick and stops (the wakeup no-ops), so
  `MAX_ITERS` never engages. The guides now say to smoke-test one tick before trusting an overnight run.
  Confirmed working on Claude Code 2.1.197.
- **Accurate re-feed description (`templates/loop.md` header + guide "does it run as intended" tables).**
  "re-feeds this file verbatim each firing" → the file is re-read each firing, delivered in full on the
  first fire / after an edit / post-compact and as a short reminder otherwise (the full text persists in
  context). The self-contained, ledger-based recovery design is unchanged and, if anything, better
  motivated.

## [0.7.0] — 2026-06-23

### Added

- **`templates/loop.md` — an opt-in autonomous evolution loop** that drives the existing
  skills unattended through the native `/loop` command. Copied to a research project's
  `.claude/loop.md`, it runs one iteration per firing: `reharm:pushing` selects the next move
  and the recommended skill (`root` / `reharmonization` / `critique` / `modal-interchange` /
  `experiment-design`) executes, with the main session auto-deciding the targets, verdicts, and
  seeds the skills normally route to the user. It **deliberately overrides the protocol's
  "nothing is auto-decided" rule** (EVOLUTION.md §3/§4) and therefore ships as a project-local
  template, **not** as a plugin skill — the override stays out of the plugin core, and the
  skill count is unchanged (still 6).
- **A loop-control contract** baked into the template: it runs as a **dynamic, self-paced** bare
  `/loop` (paced via ScheduleWakeup — enforces `MAX_ITERS` and self-terminates when idle or stagnant;
  a fixed-interval/cron `/loop` is intentionally unsupported, since only a bare `/loop` can self-pace
  and stop itself); a per-scope lock; a ledger kept **outside** the scope (EVOLUTION.md
  §8 forbids in-scope state files); reversible `deprecate` (never delete); and double logging
  (`E####.md` + ledger) for audit. Optional real experiment execution is triple-gated on
  `RUN_EXPERIMENTS=yes` **and** a configured runner (node `runner:` or scope `CLAUDE.md` §6)
  **and** an existing code-workspace path (§12) — otherwise it stops at DESIGN + handoff. When it does
  run it is **fire-and-return**: the experiment is launched in the background and a later iteration polls
  for its result (riding along with normal work; a dedicated `~240s` / `1200s+` poll only when otherwise
  idle), so a long run never blocks the loop or holds the lock; `EXP_TIMEOUT` abandons a stuck run.
- **`templates/loop.guide.md` + `templates/loop.guide.ko.md` (EN/KO)** — a long-form companion to the
  loop template: what it is and why, a *native `/loop` ↔ template design* verification table, the
  **execution model** (`/loop` is local + session-scoped — the session must stay open and the machine
  awake to fire; a laptop-closed unattended run needs cloud Routines, not `/loop`), the safeguards, the
  experiment gate, and the exact commands. Linked from the README "Autonomous mode" sections.

### Changed

- **`plugin.json` description** notes the opt-in autonomous loop template (skill set unchanged).
- **README (EN/KO)** gain an "Autonomous mode (opt-in)" section, including a **"Where it runs"** note
  (`/loop` is local + session-scoped — session open + machine awake; a closed laptop needs cloud
  Routines) and a link to the new autonomous-loop guide.
- **`templates/loop.md`** states the same execution-model limit in its invocation notes, so the
  copied-in contract stays self-contained.

## [0.6.0] — 2026-06-22

### Added

- **`type: experiment` node + a field-experiment designer skill** (`reharm:experiment-design`).
  A new node kind under
  `wiki/experiments/` that **pre-registers** the experiment which would confirm or refute a
  claim stuck at the `hardened → evergreen` gate: hypothesis, a CONFIRM/REFUTE criterion fixed
  *before* the run (the §5 reproducibility lens applied prospectively), the conditions to
  record, and a plain-language goal for an external runner. The skill is the DESIGN layer of
  the new §12 bridge — it designs and records only, never runs code and never authors
  code-level metric/verify commands (that is the runner's planner, e.g. `autoresearch`'s
  `/autoresearch:plan`). Invoked by the user; `reharm:pushing` only recommends it.
- **`EVOLUTION.md` §12 — Field Experiment Bridge** — documents the DESIGN / OPERATIONALIZE /
  EXECUTE layering, the tool-agnostic seam, the `.raw/experiments-results/` return path, and the
  testability gate (only empirically testable claims get an experiment). The experiment node
  schema lands in §2; §3, §4 Phase C, and §5 gain the pre-registration cross-references.

### Changed

- **`wiki-lint.py` validates `type: experiment` nodes** — `wiki/experiments/` is scanned,
  `experiment` joins the type enum, experiment nodes require `type/title/created/status/claim`
  (no evolution-mechanic keys), and `status` is validated against the experiment lifecycle
  (`planned/running/imported/abandoned`) instead of the maturity ladder.
- **`boundary-score.py` excludes `type: experiment`** from frontier scoring — pre-registration
  records are design artifacts, not knowledge nodes, so they never skew a claim's score.
- **Scope `CLAUDE.md` template** gains an optional experiment-runner toggle (§6).
- **README (EN/KO)** document the skill, the `experiments/` directory, and a
  pre-registration step in walkthrough ⑥.
- **Field-origin result lane renamed** `.raw/experiments/` → `.raw/experiments-results/` —
  disambiguates the run-result landing directory (the field-origin convention, §1/§12) from the
  new `wiki/experiments/` pre-registration nodes, which share the `experiment` name. Updated in
  `EVOLUTION.md`, both READMEs, the scope `CLAUDE.md` template, and the `reharm:experiment-design` /
  `reharm:reharmonization` / `reharm:pushing` skills. The `experiment` node type and the
  `wiki/experiments/` node directory are unchanged.

## [0.5.0] — 2026-06-18

### Added

- **`reharm:root` per-source fan-out** — the skill is now an *orchestrator +
  synthesizer* that never loads a raw source body into its context. Each source is
  handed to an isolated sub-agent that owns its read → summary → draft atomize; the
  main agent merges the drafts, wires cross-links, and writes the global files. This
  makes the **pollution-control invariant** structural — one source's framing can no
  longer leak into another's claims — and it keeps per-source token cost out of the
  main context. Fan-out is unconditional (one sub even for a single source); an N≥2
  threshold was considered and rejected so the invariant stays exceptionless.
- **`skills/root/per-source.md`** — a new front-matter-less worker doc the
  orchestrator spawns once per source. It lands the source, writes its
  `wiki/sources/` page, drafts claims (`status: seed`, ≤ 15) into `.reharm-draft/`,
  and returns a small JSON contract (draft paths + merge keys + supports/contradicts
  candidates) so the main agent can merge without reading raw bodies. It is handed
  **absolute paths** (worker doc + `EVOLUTION.md`) because a spawned sub does not
  inherit `${CLAUDE_PLUGIN_ROOT}` / `${CLAUDE_SKILL_DIR}`. Workers never verify or
  promote — every draft is born `seed`; maturity stays `reharm:reharmonization`'s job.
- **Scope-root `.reharm-draft/` staging** — sub-agents draft into
  `.reharm-draft/<source-stem>/` at the scope root, **outside both `wiki/` and
  `.raw/`** (the only trees `wiki-lint.py` scans). One dir per sub means zero path
  contention when two sources yield the same claim stem, and an aborted run's leftover
  drafts are inert to lint — never ingested as nodes. The main agent empties the dir
  before fan-out and after promotion. No Python changed: the staging area is invisible
  to the existing scripts by construction.

### Changed

- **`EVOLUTION.md` documents the fan-out as protocol** — the §1 scope tree gains the
  transient `.reharm-draft/` entry, and a new "Root multi-source handling" subsection
  states the pollution-control invariant and the main/sub responsibility seam (sub =
  land / summary / draft; main = merge / connect / global files / lint).
- **`reharm:root` now lints at the end of a run** (`wiki-lint.py --json`), so the
  fan-out merge is verified to leave `duplicate_stems` / `dead_wikilinks` / `orphans`
  at zero before the skill reports done.
- **Per-source overflow is preserved as `questions/` candidates** — assertions beyond
  the 15-node cap are returned by each sub as `overflow_candidates` and filed under
  `wiki/questions/` by the orchestrator, restoring 0.4.2's overflow→`questions/`
  behavior within the fan-out architecture (the sub itself never writes canonical
  `questions/`; the main agent owns that write).

## [0.4.2] — 2026-06-17

### Changed

- **`reharm:root`'s new-node cap is now per source, not per run** — the limit of
  15 new nodes applies to each source independently; overflow still lands in
  `wiki/questions/` as candidates. The procedure was already written around a
  single source ("Land the source"), so a per-run cap unfairly squeezed batch
  seeding where one run ingests several sources. The skill now also states that
  sources are processed one at a time (`skills/root/SKILL.md`).

## [0.4.1] — 2026-06-17

### Added

- **Namespaced slash commands** — each skill now ships a thin `commands/<name>.md`
  dispatcher (`/reharm:root`, `/reharm:reharmonization`, `/reharm:modal-interchange`,
  `/reharm:critique`, `/reharm:pushing`) that reads and follows the bundled
  `SKILL.md`. Plugin skills alone surface only as `/name (reharm)`; the wrappers add
  the colon-namespaced `/reharm:*` invocation while the skills keep auto-triggering.
  `plugin.json` now declares `"commands": "./commands/"`.

## [0.4.0] — 2026-06-16

### Added

- **Experiment lane** — a `.raw/experiments/` convention that routes a scope's own
  experiment / real-world results into the relevant claim's `## Field Evidence`.
  `reharm:reharmonization` Phase C owns the import; external material (papers, web,
  repos) stays seed, and ambiguous origin is confirmed in Phase B. `reharm:root` is
  unchanged — it still summarizes any source, experiment reports included
  (`EVOLUTION.md` §1, §4).
- **`reharm:pushing`** now flags a `hardened` node stuck at the empty
  `## Field Evidence` evergreen gate and recommends running an experiment — the one
  promotion only the §2 code workspace can unblock.

### Changed

- **Field Evidence entries record the conditions a result held under** (dataset,
  scale, hardware, hyperparameters), so the §5 reproducibility lens can adjudicate
  them (`EVOLUTION.md` §2).
- **The `hardened → evergreen` gate is now condition-aware** — conditional field
  evidence requires the claim's scope to match those conditions with no open
  counterexample remaining (`EVOLUTION.md` §3).
- Protocol bumped to **v0.3** (`EVOLUTION.md` header) to reflect the §1–§4 revisions.
- README (EN/KO): walkthrough ⑥ and the scope tree document the `.raw/experiments/`
  convention and the condition-aware gate.

## [0.3.0] — 2026-06-16

### Added

- **`reharm:pushing`** — a read-only next-step advisor. It inspects a scope's
  current wiki + evolution state (frontier scores, lint health, maturity
  census, the last session's stagnation verdict) and recommends which skill to
  run next — `root` (seed), `reharmonization` (evolve), or `critique`
  (adjudicate) — with the evidence behind each. It writes nothing and runs
  nothing; the user decides. Built on the existing `boundary-score.py` and
  `wiki-lint.py` scripts — no new code paths.
- Scope `CLAUDE.md` template now points to `/reharm:pushing` for orientation
  when unsure what to do next in a scope.

### Changed

- README (EN/KO): added a "why not just a wiki?" section that sharpens the
  research-specialized differentiation (claims are graded and hardened, not
  merely accumulated), plus a `reharm:pushing` usage scenario and skill-table
  entry.

## [0.2.0] — 2026-06-15

- Initial public release. Four skills — `reharm:root` (scaffold + atomic
  seeding), `reharm:reharmonization` (5-phase evolution session),
  `reharm:modal-interchange` (cross-scope mashup), `reharm:critique` (user
  adjudication of ambiguous nodes) — over the `EVOLUTION.md` protocol (v0.2).
  Ships the stdlib `boundary-score.py` (frontier scorer) and `wiki-lint.py`
  (scope health check); web search uses native tools.
