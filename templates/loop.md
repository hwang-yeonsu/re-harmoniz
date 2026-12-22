<!-- templates/loop.md — copy to  <your research project>/.claude/loop.md  and fill in CONFIG. -->
<!-- re:Harmoniz AUTONOMOUS evolution loop. Native /loop re-reads this file each firing (full text on the -->
<!-- first fire / after an edit / post-compact, else a short reminder while the full text persists in -->
<!-- context), so it must stay self-contained and recover its state from the LEDGER, not from chat memory. -->
<!-- It runs the existing /reharm:* skills; it is NOT a plugin skill itself. Invocation is at the bottom. -->
<!-- MODES: bare /loop (dynamic, self-paced — RECOMMENDED) or /loop <interval> (fixed cadence — supported; -->
<!-- ends itself via CronDelete). Never add a prompt after the interval — a prompt bypasses this file. -->
<!-- For a schedule that must survive a closed laptop use Routines, not /loop. -->

# re:Harmoniz Autonomous Evolution Loop — one iteration

## ⚠️ Contract override (read once)
This loop DELIBERATELY overrides the protocol's "nothing is auto-decided" rule
(EVOLUTION.md §3/§4). The main session acts with the user's delegated authority and
auto-decides every target / verdict / seed. It lives here — in your project's
`.claude/loop.md`, outside the `reharm` plugin — so the override stays out of the
plugin's core. Everything it does is reversible (deprecate = status flip, never delete)
and double-logged (`E####.md` + the loop LEDGER) for after-the-fact audit.

## CONFIG — fill in, then leave fixed
- SCOPE:           «absolute path to the scope (must contain .raw/ + wiki/)»
- MAX_ITERS:       «N | inf»          ← enforced by step 6 NEXT in both modes; state is in the LEDGER
- RUN_EXPERIMENTS: «no | yes»         ← the only experiment switch you set: no = design + handoff only,
                                        never runs code; yes = may LAUNCH real code (fire-and-return,
                                        then polled) once the GATE's auto-checks pass (ACT step b) —
                                        the launch spawns the runner recorded on the node as an isolated
                                        background sub-agent (default: the plugin's runner-worker doc,
                                        recorded by experiment-design; see ACT step b)
- EXP_TIMEOUT:     «duration | none»  ← a running experiment older than this → abandoned (no infinite wait)
- SIBLING_SCOPE:   «absolute path | none»   ← donor scope for modal-interchange
- STOP_ON:         reseed, change-strategy   ← stagnation verdicts that halt the loop
- LEDGER:          «<project>/.reharm-loop/<scope-name>.jsonl»   ← OUTSIDE the scope (EVOLUTION.md §8)

## DECISION POLICY — how the main session stands in for the user
- ACTIVE DECISION         : read SCOPE/CLAUDE.md `### Goal & Open Decisions` (EVOLUTION.md §1) EVERY
                            tick. Zero open decisions → STOP("no-decisions"): the loop must never
                            author, settle, or supersede a decision, and with none open it has nothing
                            to steer by. `settled` and `superseded` rows are NOT open — read the lint
                            `decisions.open` list, never the row count.
                            Pick only among open decisions that still have LOOP WORK: no answer or no
                            `## Cruxes` table yet (voicing — it also converts a 1.x deliverable), a crux a
                            dig can move, an `**Unresolved:**` line, or an answer not yet red-teamed
                            (`generation` 1 — a red-team-only session when nothing is left to dig), a
                            measurement/pilot crux with no experiment node yet (design) or with a
                            `planned` one the GATE lets it launch, or a landed result to import.
                            Everything else is OWNER-ONLY (below). One → that is the active decision.
                            Several → pick the one CLOSEST TO ANSWERABLE (fewest open cruxes that could
                            flip its verdict; no answer yet counts as farthest; tie → lowest ID), so
                            value lands soonest. None → JUDGE (c) decides between wait, ensemble and
                            STOP("awaiting-owner"). Record the ID in the ledger and in E####.md.
- OWNER-ONLY work         : what the loop never does — so it must never re-fire it either. File each
                            kind ONCE in SCOPE/wiki/questions/ under a fixed slug (filed = that page
                            exists and is not `archived`/`answered`; update it in place, never a second
                            page — and re-open a closed one in place while its condition still holds),
                            then pass over it:
                            · an ANSWERABLE answer (EVOLUTION.md §14 — survived a red team, no open crux
                              that could flip it, no `**Unresolved:**` line, no planned/running
                              experiment that would change it) → `settle-<ID>.md`;
                            · a crux whose next probe is an owner ruling → `ruling-<ID>-<C#>.md`;
                            · a crux whose experiment is `planned` but cannot launch (the GATE fails —
                              the human runs it) → `run-<ID>-<C#>.md`;
                            · a crux only a §13 escalation could move → `escalate-<ID>-<C#>.md` (its
                              condition no longer holds once a `questions/` page for that crux is
                              `status: escalated` — the report is on its way);
                            · reframe proposals → already filed by voicing as `reframe-<ID>-*.md`;
                            · two pages answering one question (lint `duplicate_answer`) → `fold-<ID>.md`;
                            · claims the loop may not prune (below) → one `needs-binding.md`.
- pushing recommendation  : take the cascade first-match as-is (already deterministic) — EXCEPT:
                            · row 2 "map the questions" (voicing topic mode) → STOP("no-decisions");
                              picking the questions is the owner's call, not the loop's.
                            · a row whose work is OWNER-ONLY → file it (if not yet filed) and pass over
                              it: row 7 (run ensemble on that answer first if it is stale), row 10,
                              row 11 (never auto-escalate — manual-only, §13), and rows 5 / 8 when all
                              that triggers them is owner-only (reframe proposals, duplicate answers;
                              the never-auto-prune kinds below). A `planned` experiment is not pushing's
                              business: JUDGE (b) launches it or files it.
                            A passed-over row → take pushing's next secondary candidate (or current).
- voicing                 : QUESTION MODE ONLY, on the question pushing named (row 3, or row 12 case 4). Fill the frame
                            from SCOPE/CLAUDE.md and the sources; what only the owner knows becomes an
                            owner-ruling crux, not a guess. Reframes and candidate questions are filed in
                            SCOPE/wiki/questions/ for the owner — never applied, never written as rows.
- reharmonization Phase B : auto-pick ONE target in the active decision's answer: a crux with a landed
                            result to import (import-only — no dig needed) first, then an
                            `**Unresolved:**` line or a condition Phase A found contradicted, then the top
                            open crux a dig can move, by value of information (EVOLUTION.md §4 Phase B;
                            tie → lowest crux ID), else a red-team-only session (§4 Phase B). Never dig
                            an OWNER-ONLY crux or a measurement/pilot crux (the experiment path —
                            importing a landed result is not a dig). No allowed target at all → no session
                            this tick: run the active decision's remaining loop work instead
                            (experiment-design on its pilot/measurement crux), or re-resolve per JUDGE (c).
                            Record the pick and its rationale in E####.md "Question & Crux".
- prune sweep (Phase C)   : auto-apply ONLY the unambiguous case — a claim whose every served decision
                            is `settled`, or whose branch a design decision absorbed this tick
                            collapsed. Every auto-prune writes its restore point: append
                            `Pruned from <status>: <reason> (YYYY-MM-DD)` to the body BEFORE flipping
                            `status: pruned` (EVOLUTION.md §3) — a prune the human cannot undo is not
                            a prune the loop is allowed to make.
                            NEVER auto-prune three kinds of node:
                            · `unassigned` (lint `unassigned_claims`) — a missing `serves:` is usually
                              a binding gap, not a dead branch; pruning it hides work rather than
                              shedding it.
                            · `stale` (lint `stale_serves_target`) — bound to a `superseded` decision,
                              i.e. a question that was REPLACED, not answered. Its successor is a
                              re-binding judgement, and picking successors is the owner's call.
                            · `crux-less` — no open crux cites it (a retired crux's ledger, or a pre-2.0
                              claim no crux ever cited). It may hold evidence a later crux needs;
                              whether to keep it is the owner's call.
                            File all three in SCOPE/wiki/questions/ as one "needs binding" entry for the
                            human. Log the counts in the ledger (`pruned`, `needs_binding`).
- reharmonization Phase D : the answer red team runs as three ISOLATED lenses (redteam.md — premortem /
                            alternative / transfer; never the session narrative). Objections are graded
                            by impact on action; `condition`s are absorbed into the answer; the question
                            is never shrunk to escape one. A `fatal` → revise the verdict (or rebut it
                            from the evidence), then re-judge ONCE with the re-spawned isolated lenses —
                            a fatal is never cleared in-context, and the generation is earned only if
                            the re-judge returns none (§5). A `condition` absorbed by changing the
                            verdict itself takes the same re-judge, and the bottom line stays three
                            lines (conditions go to `## Conditions & risks`). A fatal still standing →
                            downgrade the verdict to what it leaves standing, write the `**Unresolved:**` line,
                            and move on. Claim refuters run only on a crux ledger that a
                            crux reading rests on, at the depth EVOLUTION.md §5.1 assigns (load-bearing →
                            all 3 lenses, ≥2/3 must survive; serves but not load-bearing → 1 lens by
                            evidence_class; bears on no open decision → do NOT judge). They stay ISOLATED
                            (refuter.md; no mutation narrative, never told their depth), judge the claim
                            as used, and refute on material doubt. Re-judge a ledger AT MOST ONCE per
                            tick (§5.3) — then file the residue as a question and move on.
- critique adjudication   : adjudicate by evidence — clear support → adopt/reject; a contradiction
                            pair → resolve by evidence weight (absorb into ## Objections & Limits);
                            both sides weak → needs-research (open a crux row in the answer it bears
                            on, or sharpen into questions/; do NOT assert); total collapse → deprecate.
                            Touch confidence/status only; never raise generation, never rule on an
                            owner-ruling crux, never adopt a reframe, and never flip a decision's row to
                            `settled` — those are the owner's rulings. When a verdict looks like it
                            settles one, say so in the ledger `summary` and leave the row alone.
- experiment-design target: auto-pick the top open crux (active decision first) whose next probe is a
                            measurement or pilot and that has no experiment node yet — or whose
                            `planned` node the GATE now lets the loop launch (ACT b). Judge testability
                            from the crux row and the answer's conditions (non-empirical → the skill
                            rewrites the crux's Next probe to a dig and redirects to reharmonization).
                            Never ask for a missing workspace path: the design records it as unset,
                            the GATE fails, and JUDGE (b) files `run-<ID>-<C#>.md` for the owner.
- modal-interchange       : ALWAYS on the answer pushing named (row 16), never another. SIBLING_SCOPE
                            set → cross-scope mode: auto-find one genuine crossover (seed only); if
                            none, file the reason in SCOPE/wiki/questions/. SIBLING_SCOPE = none →
                            adjacent mode on that answer, fields auto-picked from its structural
                            problem; append-only (never the verdict, the readings or the confidence).
                            Every outcome — a crossover, none found, nothing offline — writes its
                            `modal-interchange | … D#` log line naming that answer: that line is what
                            stops row 16 from firing on it again.
- ensemble                : refresh the stale answer pushing named, else the ACTIVE DECISION's. Safe to
                            automate: it rewrites only that answer page from what the wiki already
                            holds, gains no generation, and touches no other node (EVOLUTION.md §14).

## PROCEDURE — do this exactly once per firing, then step 6
0. LOCK   — if `<LEDGER>.lock` exists, read the ISO ts written inside it: younger than ~1h → another
            iteration is genuinely mid-flight → STOP("overlap") (do NOT record or remove it — the lock is
            not yours). Older than ~1h → a crashed/abandoned iteration (no healthy iteration holds the lock
            that long: it wraps ONE skill run, and experiments are fire-and-return that UNLOCK before their
            wait) → reclaim it. Otherwise create `<LEDGER>.lock` and write the current ISO ts into it.
1. LOAD   — read the LEDGER tail: N = number of completed iterations, plus the last decision/result.
            If MAX_ITERS ≠ inf AND N ≥ MAX_ITERS → STOP("count-reached").
2. JUDGE  — (a) OPEN DECISIONS: read SCOPE/CLAUDE.md's `### Goal & Open Decisions` (lint
            `decisions.open`). None → STOP("no-decisions") before spending anything — every downstream
            choice is measured against it (name any experiment still `running` in the stop report; its
            result returns through root whenever it lands). Lint `unparsed_decision_rows` non-empty →
            STOP("bad-scope"): pushing refuses to rank until the row is fixed, and a left-in template
            placeholder row would read as an open D1.
            (b) EXPERIMENTS — the live nodes (`planned` or `running`), one run at a time:
            • a result for one has landed in SCOPE/.raw/experiments-results/ → R = reharmonization on the
              crux it serves (import-only: Phase C imports the result against the pre-registered criterion,
              flipping the node imported/abandoned) — whether the node reads `running` or, run by hand,
              still `planned`. Check this before launching anything. That result's decision is the
              ACTIVE DECISION for this tick, so Phase B picks the import even when (c) would pick another.
            • a `running` node, no result yet, and (now − the launch ts in the LEDGER) < EXP_TIMEOUT →
              still running; do NOT relaunch. Go on to (c) for a NON-experiment R; if nothing else is left →
              R = wait (poll only; no action this iteration). A node launched by hand has no ledger ts: it
              never times out here and the loop never waits on it — (c) names it when the loop stops.
            • a `running` node, no result yet, and ≥ EXP_TIMEOUT → set the node `status: abandoned`, then
              STOP("exec-blocked-needs-human").
            • no `running` node, but a `planned` one serving an open decision whose crux is still open (or
              `robust` on this very pilot), oldest first → GATE passes (ACT experiment-design (b)) →
              R = experiment-design: reuse the node, straight to EXECUTE. GATE fails → file
              `run-<ID>-<C#>.md` (OWNER-ONLY) if not yet filed, and go on to (c). pushing drops a crux
              waiting on its run from its ranking, so this is where planned runs launch. A `planned` node
              whose crux was since resolved or made moot is never launched — the prune sweep's
              experiment-queue walk retires it (EVOLUTION.md §4 Phase C).
            (c) ACTIVE DECISION per DECISION POLICY. No open decision has LOOP WORK → R = root if `.raw/`
            holds material not yet landed (as pushing counts it — it may bear on answers the owner is
            about to act on), else R = ensemble on an open decision's answer that is stale (it folds new
            evidence in — which may open a crux a dig can move — and clears the staleness, so it cannot
            repeat), else R = wait if an experiment the loop launched is still running, else file every
            OWNER-ONLY notice not yet filed (DECISION POLICY) and STOP("awaiting-owner") — naming any
            run started by hand, whose result (b) imports whenever the loop next runs.
            (d) Otherwise run `/reharm:pushing SCOPE`. From its read-only report take:
            R ∈ {root, voicing, reharmonization, critique, modal-interchange, experiment-design, ensemble,
            current} (rows the DECISION POLICY skips — escalation, owner-only work — are passed over for
            the next candidate), its evidence, the latest stagnation verdict, and the soonest
            re-verification date.
            • stagnation verdict ∈ STOP_ON         → STOP("stagnation:" + verdict). Checked first — but
              only while pushing's row for it (12 or 13) still fires: once its skill has run since that
              eval (say the owner re-mapped by hand), the verdict no longer stops the loop. Under
              `reseed`, a row-4 root on unlanded material goes ahead — new material is reseed's remedy.
            • R = current, or every candidate passed over → the ACTIVE DECISION still has LOOP WORK (else
              (c) would have resolved R), so take that work directly — pushing ranks the whole scope, this
              loop steers by the active decision: no answer or no `## Cruxes` table → voicing on it; a
              landed result, a crux a dig can move, an `**Unresolved:**` line or `generation` 1 →
              reharmonization; a `pilot` crux with no experiment node → experiment-design on it. Nothing
              of the kind after all → STOP("nothing-pending"); report the soonest date.
3. ACT    — perform EXACTLY ONE action for R, auto-deciding every choice per DECISION POLICY. A skill that
            would ask the owner never does inside a tick: the DECISION POLICY answers, or the item is
            filed as OWNER-ONLY and the action stops there (an unanswered ask holds the lock and kills
            the loop):
            • root              → `/reharm:root`  (land only the unprocessed .raw/ material;
                                   the loop never invents new external sources — that is what reseed signals).
            • voicing           → `/reharm:voicing SCOPE <the question pushing named>` (question mode only).
            • reharmonization   → `/reharm:reharmonization SCOPE`
            • critique          → `/reharm:critique SCOPE`
            • modal-interchange → `/reharm:modal-interchange SCOPE SIBLING_SCOPE <the ID pushing named>`
                                   (cross-scope) — or, with SIBLING_SCOPE = none,
                                   `/reharm:modal-interchange SCOPE <the ID pushing named>` (adjacent mode)
            • ensemble          → `/reharm:ensemble SCOPE` (question auto-picked per DECISION POLICY)
            • experiment-design → (only when NO experiment is running — one at a time; a running one is
                                   handled by JUDGE's poll above, not relaunched here):
                (a) DESIGN  : `/reharm:experiment-design «the chosen crux (D#/C#) or claim»`
                              → pre-registration node (status: planned) + a ## Handoff block.
                              If a `planned` node already exists, reuse it and go to (b).
                (b) EXECUTE : launch the real experiment ONLY if the GATE passes. The GATE is one switch
                              plus two auto-checked prerequisites:
                              1. RUN_EXPERIMENTS = yes         (CONFIG — the only part you set)
                              2. code-workspace path exists    (SCOPE/CLAUDE.md §2 Metadata)
                              3. a runner is recorded          — the node's `runner:` OR SCOPE/CLAUDE.md
                                                                 §6 Toggles. experiment-design records the
                                                                 plugin's runner-worker doc as the default
                                                                 at design time, so a fresh node normally
                                                                 passes; a node with neither (an older
                                                                 design) → re-run (a) on its target — the
                                                                 design skill refreshes it with the lane.
                              • Pass → FIRE-AND-RETURN: launch the runner in the BACKGROUND and do NOT
                                       wait for it (blocking would hold the lock for the whole run):
                                       - entry point is a worker doc (a .md — the default runner-worker):
                                         spawn ONE background sub-agent (the RUNNER) instructed to "read
                                         <that absolute path> and follow it", passing absolute paths
                                         inline: the pre-registration node, the code workspace, the
                                         result sink (SCOPE/.raw/experiments-results/), and EVOLUTION.md
                                         (subs don't inherit plugin env vars). Per the worker doc it
                                         OPERATIONALIZEs in the workspace (authoring + dry-running under
                                         <workspace>/.reharm-runner/<node-stem>/), EXECUTEs under the
                                         pre-registered Conditions, and writes its report — or a BLOCKED
                                         report when the goal cannot be operationalized (missing data,
                                         hardware, credentials) — to the result sink. It never touches
                                         the wiki and never judges the crux or claim.
                                       - entry point is a command (an external runner): launch that
                                         command (run_in_background, or submit to the external runner).
                                       Flip the node to status: running; the runner's report must land in
                                       SCOPE/.raw/experiments-results/. This iteration ENDS here — a later
                                       JUDGE collects the result (do NOT judge it now; a blocked report
                                       imports as abandoned and goes back to a human).
                              • Fail → stop after DESIGN; record gate = "exec-blocked".
            • wait              → do nothing this iteration (an experiment is in flight); go to step 6.
            • on any action error → record it, then STOP("action-error").
4. RECORD — append ONE JSONL line to the LEDGER (this is the loop's ONLY state; it lives outside the scope —
            the scope's own files are updated by the skills above, per EVOLUTION.md §8):
            {"n": N+1, "scope": "SCOPE", "R": "<R>", "cmd": "<command run>", "summary": "<one line>",
             "decision": "<active decision ID, or null when none applied>",
             "targets": ["<node stems this iteration mutated/judged — [] for non-node actions>"],
             "pruned": <count auto-pruned this iteration>, "needs_binding": <count filed for the human>,
             "eval_pass": <bool|null>, "stagnation": "<verdict>", "gate": <null|"exec-blocked">,
             "exp": <null|"launched"|"waiting"|"imported"|"abandoned">,
             "ts": "<ISO 8601 timestamp>", "stop": <null|"<reason>">}
            (For an experiment "launched" line, this ts IS the launch time JUDGE reads back for EXP_TIMEOUT.)
5. UNLOCK — remove `<LEDGER>.lock`.
6. NEXT   — continue or end per the INVOCATION MODE. The firing's own text tells you which mode you are
            in: a dynamic tick instructs you to re-arm ScheduleWakeup; an interval tick says the recurring
            cron fires the next tick automatically. Follow that instruction:
            • DYNAMIC (bare /loop) — no stop reason → call ScheduleWakeup with prompt set to the literal
              sentinel `<<loop.md-dynamic>>` — NOT "/loop" or an empty string (neither is the sentinel);
              the runtime re-expands it to this file at fire time. Delay: normal iteration → 1200–1800s;
              R = wait (only an experiment in flight, nothing else to do) → poll ~240s if the run is
              short/unknown (stays inside the 5-min cache window; avoid 300s), 1200s+ if known-long.
              Heavy iterations (researchers + red team) always take the long delay — never poll those.
              A stop reason → OMIT the ScheduleWakeup call; that ends the loop.
            • INTERVAL (/loop <interval>) — no stop reason → do NOTHING (the cron re-fires by itself;
              never call ScheduleWakeup in this mode). A stop reason → CronList, find this loop's
              recurring job, CronDelete it — that ends the loop. (If the delete fails, the next tick
              re-derives the same stop from the LEDGER and retries; if the delete keeps failing, tell
              the user to cancel the cron manually — CronList → CronDelete, or ask to cancel it by job
              ID.) The cadence is fixed, so there is no experiment short-poll in this mode — a
              running experiment is simply re-checked on the next tick.

## STOP reasons (always written to ledger `stop`)
count-reached · nothing-pending · stagnation:reseed · stagnation:change-strategy ·
action-error · overlap · bad-scope · exec-blocked-needs-human · no-decisions · awaiting-owner

`no-decisions` means the scope declares no OPEN decision (none written, or all settled). That is a
clean, healthy stop, not a failure: either the work is done, or the owner needs to write the next
decision into SCOPE/CLAUDE.md (`/reharm:voicing` in topic mode proposes candidates; the owner picks).
The loop deliberately cannot do it — a loop that invents its own goals optimizes whatever it happens
to find.

`awaiting-owner` means no open question has work the loop may do: each answer is answerable, or what
is left is owner-only — a ruling, a manual run, an escalation, a reframe (all filed in
SCOPE/wiki/questions/). Also healthy: research has done its part, and `/reharm:critique` takes it from
here.

Any stop reached AFTER this iteration took the lock (step 0) still completes RECORD (the ledger line, with
`stop` set) and UNLOCK before ending — a stop reason only changes step 6 (dynamic: omit the wakeup;
interval: CronDelete the loop's cron job); it never skips releasing the lock. The one exception is `overlap` (and a pre-lock `bad-scope`): the lock belongs to another
live iteration, so exit without recording or removing it.

## How to invoke — run from the research project root; both forms re-read THIS file each firing
- RECOMMENDED — dynamic, self-paced:  `/loop`      (delay chosen per tick; ending = not re-arming — fail-safe)
- SUPPORTED  — fixed cadence:         `/loop 2h`   (interval ONLY — `/loop 2h <prompt>` would bypass this file)
Both modes enforce MAX_ITERS / STOP_ON via step 6 (set MAX_ITERS: N for a bounded run, inf for open-ended).
Why dynamic is the default: its ending is fail-safe — the loop ends by NOT re-arming its own wakeup —
while interval mode keeps firing until the loop actively CronDeletes its job; a missed delete means no-op
STOP ticks until you cancel the job (CronDelete, or ask to cancel it by job ID) or the 7-day expiry.
Pick interval mode when a predictable wall-clock cadence is
worth that trade. Run one loop per scope.
Either way the loop is LOCAL + session-scoped: the session must stay open AND the machine awake to fire
(a closed or sleeping laptop will not run it). Mid-run compaction (auto, or a manual /compact between
ticks) is SAFE: the schedule lives in the process, not the context; the next firing re-feeds this file in
full; state is in the LEDGER. /clear or a fresh conversation KILLS the schedule. For a fixed wall-clock
schedule (e.g. nightly) or a laptop-closed, unattended run, use cloud Routines (`/schedule`) — NOT this
template.
