<!-- templates/loop.md — copy to  <your research project>/.claude/loop.md  and fill in CONFIG, or let -->
<!-- /reharm:loop-setup do both. Native /loop feeds this file to every tick and CUTS IT AT 25,000 BYTES -->
<!-- so it stays short, self-contained and stateless: a tick -->
<!-- recovers its state from the LEDGER, never from chat memory. It runs the /reharm:* skills; it is not one. -->

# re:Harmoniz Autonomous Evolution Loop — one iteration

## ⚠️ Contract override (read once)
This loop DELIBERATELY overrides the protocol's "nothing is auto-decided" rule (EVOLUTION.md §3/§4). The
main session acts with the user's delegated authority and decides every target, verdict and seed itself —
except the OWNER-ONLY work below, which it files and never does. The override lives here, in your project's
`.claude/loop.md`, so it stays out of the plugin's core. Everything it does is reversible (deprecate = status
flip, never delete) and logged twice (`E####.md` + the LEDGER) for after-the-fact audit.

**Everything that is not the owner's to decide keeps moving**: no idle time between ticks, no question asked
inside one, and no stop while any open decision still has work the loop may do.

## CONFIG — fill in, then leave fixed
- SCOPE:           «absolute path to the scope (must contain .raw/ + wiki/)»
- MAX_ITERS:       «N | inf»          ← iterations per run; the user starting /loop again starts a new count
- RUN_EXPERIMENTS: «no | yes»         ← no = design + handoff only; trials run (§6.4); yes = may launch real
                                        code once the GATE passes (ACT, experiment-design)
- EXP_TIMEOUT:     «duration | none»  ← a running experiment older than this is abandoned and filed
- SIBLING_SCOPE:   «absolute path | none»   ← donor scope for modal-interchange
- STOP_ON:         reseed, change-strategy   ← stagnation verdicts that, when their remedy has run and not
                                               helped, make the loop leave that decision alone (JUDGE d)
- LEDGER:          «<project>/.reharm-loop/<scope-name>.jsonl»   ← OUTSIDE the scope (EVOLUTION.md §8)

## DECISION POLICY — how the main session stands in for the user
- LOOP WORK               : what the loop may do on an open decision, PASSED OVER items excepted —
                            · no answer, or no `## Cruxes` table → voicing (it converts a 1.x page too);
                            · an `**Unresolved:**` line, an answer no red team has passed (`generation` 1), or an
                              open crux a `dig` can move (an empty or unknown probe reads as `dig`; web search
                              disabled → only if a trial can show it or the scope holds something unread) →
                              reharmonization;
                            · an open `pilot` crux with no run pending (no `planned` or `running` node, no open
                              `run-` notice, no landed result its answer does not link yet: that one gets a refresh)
                              → experiment-design, also when only the owner can run it; with a `planned` node the
                              GATE passes and no other run going → launch it.
- PASSED OVER             : an item that failed twice, or a decision whose stagnation outlived its remedy. The
                            ledger line that gives it up names it in `passed`; the rest of THIS RUN (step 2)
                            skips it and goes on with everything else. One stuck item never ends the run. Such a
                            decision gets no more sessions, but its measurements go on: a landed result is
                            imported, and a `pilot` crux that has had no run yet gets one.
- ACTIVE DECISION         : read SCOPE/CLAUDE.md `### Goal & Open Decisions` (EVOLUTION.md §1) EVERY tick —
                            the lint `decisions.open` list, never the row count: `settled` and `superseded`
                            rows are not open. Among the open decisions with LOOP WORK take the one closest to
                            answerable (fewest open cruxes that could flip its verdict; no answer yet counts
                            as farthest; tie → lowest ID), so value lands soonest.
- OWNER-ONLY              : what the loop never does and never waits for. File each ONCE as
                            SCOPE/wiki/questions/<slug>.md — `type: question`, `title`, `created`,
                            `status: open`, a link to the answer, what is asked and what hangs on it — then
                            pass over it. Filed = the page exists and is not `answered`/`archived`. Its
                            condition is gone → close it (`answered`); holds again → re-open it, never write
                            a second one.
                            · an ANSWERABLE answer (EVOLUTION.md §14) → `settle-<ID>`; if it is stale, this
                              tick refreshes it (ensemble) and a later one files it;
                            · a crux whose probe is `ruling` → `ruling-<ID>-<C#>` (not one waiting on another: `ruling — C2 first, then …`);
                            · a run the loop cannot make: the GATE fails, or it came back blocked, timed out or
                              was lost twice in one run (node `abandoned`) → `run-<ID>-<C#>`: what it needs. An abandoned
                              run is registered afresh, same criterion, only once the owner has answered that;
                            · a crux whose probe is `escalate` → `escalate-<ID>-<C#>`, until a page for it is
                              `status: escalated` (§13 is manual-only);
                            · two pages answering one question (`duplicate_answer`) → `fold-<ID>`;
                            · claims the loop may not prune (below) → one `needs-binding`;
                            · reframes → voicing files them itself (`reframe-<ID>-*`).
- pushing                 : take its first row that is not OWNER-ONLY. Row 2 (map the questions) →
                            STOP("no-decisions"). Rows 5, 7-11 triggered only by OWNER-ONLY items →
                            file those, take the next candidate; any other `planned` run: skip, JUDGE (b) has it.
- voicing                 : question mode only, on the question pushing named. Fill the frame from
                            SCOPE/CLAUDE.md and the sources; what only the owner knows becomes a `ruling`
                            crux, not a guess. Reframes are filed, never applied; no decision row is written.
- reharmonization Phase B : one target in the active decision's answer, the first that exists: a landed result
                            to import (no dig needed; where it was judged by a limit the loop set and the owner
                            has not ruled, say which action follows on each side of it — such a limit never flips
                            the verdict) · an `**Unresolved:**` line or a condition Phase A found
                            contradicted · the top open `dig` crux by value of information (tie → lowest ID) ·
                            else a red-team-only session. Never dig a `pilot`, `ruling` or `escalate` crux.
                            Record the pick and why in E####.md "Question & Crux".
- prune sweep (Phase C)   : auto-apply ONLY a claim whose every served decision is `settled`, or whose branch a
                            design decision absorbed this tick collapsed — and append its restore point
                            `Pruned from <status>: <reason> (YYYY-MM-DD)` BEFORE flipping `status: pruned`.
                            NEVER prune the `unassigned` (usually a binding gap), the `stale_serves_target` (its
                            successor is the owner's pick) or the crux-less (a later crux may need it):
                            file them all in the one `needs-binding` page.
- reharmonization Phase D : exactly as §5 says — isolated lenses, at most one re-judge of the answer and one
                            per ledger. What still stands becomes an `**Unresolved:**` line; move on.
- critique                : adjudicate by evidence: clear support → adopt/reject; a contradiction → resolve by
                            evidence weight; both sides weak → an open crux row carries the dispute, no assertion
                            (either way take out both callouts and the `contradicts:` links, or lint never
                            clears); total collapse → deprecate. Touch confidence and status only. Never settle a
                            row, rule a `ruling` crux, adopt or reject a reframe, escalate a question or raise a
                            generation; if a verdict looks like it settles a decision, say so in `summary`.
- experiment-design       : the top open `pilot` crux with no run pending, the active decision's first. Non-empirical
                            → the skill rewrites its probe to `dig`. No workspace path → it records it unset. No
                            part can be run here (a rollout, their users) → `runner: owner`: the GATE leaves it.
                            A pass/fail limit that only the owner can set and the Frame does not give (how slow is
                            too slow, how many misses) → fix a provisional one, file it as a `ruling` crux in
                            this same tick, and have the runner report raw values. Once ruled, the owner's limit
                            replaces it: in a node that has not run, in a fresh registration, and at import.
- modal-interchange       : on the answer pushing (or JUDGE c) named, never another. SIBLING_SCOPE holds something
                            to cite → cross-scope, one genuine crossover; else adjacent mode, fields picked from
                            its structural problem. Every outcome writes its `modal-interchange | … D#` log line —
                            that line is what keeps it from firing on the same revision again.
- ensemble                : the stale answer pushing (or JUDGE c) named, that page only.

## PROCEDURE — do this exactly once per firing
A firing is the user's own /loop, a scheduled tick, or a `<task-notification>` that a launched run finished. Its
text says the mode: DYNAMIC (bare /loop) or INTERVAL (/loop <interval>). A notification does not: CronList shows
this loop's job → INTERVAL, else DYNAMIC. EVERY firing starts at step 0 — also when the tick before it died half-way:
JUDGE finds what is left of its work.

0. ARM    — DYNAMIC mode (bare /loop): your FIRST call, before you read or check anything, is
            ScheduleWakeup {delaySeconds: 60, prompt: "<<loop.md-dynamic>>", noop: false, reason: "next step"}.
            That is the next tick. It fires only once this turn is over — finished, or dead on an error — so the
            loop neither idles nor dies half-way. Firing used up the last one, so every firing arms its own. Its
            reply tells you to end the turn: do NOT, this tick starts here. INTERVAL mode → no such call.
            The user's own /loop, in either mode → a run starts: mark it in that same message, with Bash
            `mkdir -p <LEDGER's folder>; echo "{\"R\":\"start\",\"session\":\"$CLAUDE_CODE_SESSION_ID\",\"ts\":\"$(date -Iseconds)\"}" >> <LEDGER>`.
1. LOCK   — `<LEDGER>.lock` holds `<ISO ts> <session id>` (Bash: `$CLAUDE_CODE_SESSION_ID`) and, below it, the
            action once ACT has begun. If it exists:
            · written by THIS session → an earlier tick died half-way (a session runs one at a time) → note the
              action it holds, take it over;
            · another session's, younger than ~1h → a live loop → STOP("overlap"): the lock is not yours, so
              leave it and the LEDGER alone, and name both in the report;
            · older than ~1h → abandoned → take it over.
            Then write your own.
2. LOAD   — THIS RUN = the LEDGER's lines after this session's last `start` (none → write step 0's mark now). One of
            them has `stop` set → the run is over: UNLOCK, end it again per step 7, do nothing else.
            A tick died (step 1) before its RECORD (no step 5 line newer than the lock), and this firing is not the
            user's /loop (they may have interrupted it) → append {"R": "died", "error": "<the lock's action, or
            JUDGE if it holds none>", "passed": [], "ts": "<ISO 8601>"}: one failure of that action. A second in
            THIS RUN → PASS IT OVER, in that same line; JUDGE twice in a row → STOP("stuck").
            N = THIS RUN's lines without `start` and `wait`; N ≥ MAX_ITERS → STOP("count-reached"). Take the last line's
            R, result and `error`.
3. JUDGE  — find R, this tick's one action, never an item PASSED OVER in THIS RUN:
            (a) Lint `unparsed_decision_rows` non-empty → STOP("bad-scope"): a row nobody can read steers
            nothing. `decisions.open` empty → STOP("no-decisions").
            (b) EXPERIMENTS — the `planned` and `running` nodes, one run at a time (`runner: owner` ones aside):
            • a report for one has landed in SCOPE/.raw/experiments-results/, whoever ran it →
              R = reharmonization on the crux it serves, whose decision is the ACTIVE one this tick (import-only:
              Phase C lands it through root and judges it against the pre-registered criterion). A blocked
              report → `abandoned`, and file or re-open `run-<ID>-<C#>` in this same tick.
            • a `running` one the loop launched (ACT leaves a `Launched` line; only the last one counts):
              - over without a report, because its task ended or that line names another session (a job
                submitted to a runner outlives both: ask the runner) → lost, not blocked: R = experiment-design,
                EXECUTE it once more (the worker picks up what is still going or done);
              - lost after two launches in THIS RUN, or still going past EXP_TIMEOUT → stop its task and, once
                `ps` shows that the PID in `<workspace>/.reharm-runner/<node>/run.pid` really is this run, its whole
                process group (`kill -- -<PID>`; none of it may survive), `abandoned`, file `run-<ID>-<C#>`, go on.
              One `Launched` by the owner: leave it. No such line (started by hand, or by a 1.x loop) → leave it
              too, and file `run-<ID>-<C#>`: is it still going? It holds up every other run.
            • none `running`, and a `planned` one, oldest first, serves an open decision through a crux still open
              (or `robust` on this very pilot) → GATE passes → R = experiment-design, straight to EXECUTE; only
              the runner is missing → R = experiment-design, DESIGN (it records the default one); otherwise file
              `run-<ID>-<C#>`, go on. A node whose crux was resolved or made moot is never launched; the prune
              sweep retires it.
            (c) No open decision has LOOP WORK → idle work, the first that applies:
            • `.raw/` material not yet landed, as pushing counts it → R = root;
            • an open question's answer that is stale (§14) → R = ensemble on it;
            • an open question's answer that is not ANSWERABLE yet, with no `modal-interchange` line in log.md
              dated on or after its `updated`, where SIBLING_SCOPE holds something to cite (an answer, claim or
              mashup) or its `## Adjacent evidence` is empty (web search disabled → only the sibling case) →
              R = modal-interchange on it;
            • a run this loop launched is still going → R = wait;
            • none → file every OWNER-ONLY item not yet filed; an item was PASSED OVER → STOP("stuck"), else
              STOP("awaiting-owner").
            (d) Otherwise run `/reharm:pushing SCOPE` and take R from its report per the DECISION POLICY. (An
              ACTIVE DECISION already PASSED OVER → its `pilot` crux's design, directly.)
            • STAGNATION goes before pushing's own order: the verdict of the ACTIVE DECISION's last session gets
              its remedy, once — pushing's row 12 / 13 names the skill; for `reseed` with nothing to land that is
              voicing, to widen the scan. If the first session after that remedy still earns a verdict in STOP_ON
              (THIS RUN's lines show both), or there is no remedy (`reseed`, web search disabled, nothing to
              land) → PASS OVER the decision and judge again.
            • `current`, or every candidate passed over → do the ACTIVE DECISION's LOOP WORK directly.
4. ACT    — append `<R> <its target>` to the lock, then perform EXACTLY ONE action for R. No skill asks the owner
            inside a tick: the DECISION POLICY answers, or the item is filed as OWNER-ONLY. A skill's closing "stop"
            or "hand off" ends the skill, not the tick — go on to step 5. Spawn sub-agents in the FOREGROUND
            (`run_in_background: false`; several in one message run in parallel), so the tick outlives them; only an
            experiment runs in the background.
            • root              → `/reharm:root SCOPE` (only what lies in `.raw/`; it fetches nothing new)
            • voicing           → `/reharm:voicing SCOPE <ID>`
            • reharmonization   → `/reharm:reharmonization SCOPE`
            • critique          → `/reharm:critique SCOPE`
            • ensemble          → `/reharm:ensemble SCOPE <ID>`
            • modal-interchange → `/reharm:modal-interchange SCOPE [SIBLING_SCOPE] <ID>`
            • experiment-design → DESIGN: `/reharm:experiment-design <D#/C#>` writes the `planned` node; the next
                                  tick's JUDGE (b) launches or files it. EXECUTE a `planned` node, or a lost
                                  one, only through the GATE — all three, checked now:
                                  1. RUN_EXPERIMENTS = yes;
                                  2. the code-workspace path in SCOPE/CLAUDE.md §2 exists;
                                  3. a runner is recorded — the node's `runner:`, else SCOPE/CLAUDE.md §6 — and
                                     it is not `owner`. (Neither → re-run DESIGN on its target; it records the
                                     plugin's runner-worker.)
                                  FLIP, FIRE, RETURN — first set the node `status: running` and add a line
                                  `Launched <ISO ts> by the loop, session <id>` under its `## Handoff`; then
                                  launch in the background and never wait for it:
                                  · a worker doc (.md, the default) → ONE background sub-agent told to "read
                                    <its absolute path> and follow it", with absolute paths inline: the node, the
                                    code workspace, the sink SCOPE/.raw/experiments-results/. It never touches the
                                    wiki and never judges;
                                  · a command → run it in the background, or submit it to its runner and add
                                    the job ID to that line.
                                  Never judge the result in this tick.
            • wait              → nothing.
            • the action failed — an error, a denied tool, or (any R but a session) its trigger stands exactly as
              before → record what in `error`; the next tick retries from the state it finds. The same action
              failed or died before in THIS RUN → PASS IT OVER; a launch is also filed as `run-<ID>-<C#>`, its node
              back to `planned`.
5. RECORD — append ONE JSONL line to the LEDGER, the loop's ONLY state (the skills update the scope's own files):
            {"n": <running number>, "scope": "SCOPE", "R": "<R>", "cmd": "<command run>",
             "summary": "<one line>", "decision": "<active decision ID | null>",
             "targets": ["<node stems mutated or judged>"], "pruned": <count>, "needs_binding": <count>,
             "eval_pass": <bool|null>, "stagnation": "<verdict of the latest eval | null>",
             "gate": <null|"exec-blocked">, "exp": <null|"launched"|"waiting"|"imported"|"abandoned">,
             "error": <null|"<what failed>">, "passed": ["<D# | D#/C# | node given up in this tick>"],
             "ts": "<ISO 8601>", "stop": <null|"<reason>">}
6. UNLOCK — remove `<LEDGER>.lock`, if it still names this session.
7. NEXT   — • DYNAMIC → no ScheduleWakeup call since THIS firing began? Make step 0's call now, or the
              loop ends here. Otherwise the next tick is armed: end the turn.
              Two cases replace it, with one more ScheduleWakeup:
              - R = wait → 1800 s, `noop: true`: a background run wakes the session itself when it finishes, the
                timer is only the fallback. A run the session cannot see (submitted elsewhere) → also arm a
                Monitor on the result sink.
              - a stop → `stop: true`.
            • INTERVAL → the cron fires the next tick: call nothing. A stop → CronList, then
              CronDelete this loop's job; if that keeps failing, give the user the job ID to cancel.
            A stop closes with a report to the user: why it stopped, each open question's verdict and confidence,
            any run still going or `planned`, whatever was PASSED OVER and why, a `dig` crux that waits for new
            `.raw/` material, and every notice waiting — `/reharm:critique` rules on them, `/loop` resumes.

## STOP reasons (written to the ledger `stop`)
Every stop still does RECORD, UNLOCK and NEXT (which cancels the armed tick); `overlap` does only NEXT.
- awaiting-owner       — healthy: what is left is the owner's (settle, rule, run, escalate, reframe), all filed.
- no-decisions         — healthy: nothing is open. The owner writes the next one (`/reharm:voicing` in topic mode
                         proposes candidates); a loop that invents its own goals optimizes whatever it finds.
- count-reached        — MAX_ITERS iterations done; /loop starts the next run.
- stuck                — everything else is done; what is left failed twice, or its stagnation remedy did not
                         help (or JUDGE died twice in a row). The report names it (`passed`); the next `/loop`
                         tries it again.
- user                 — the user said stop: record it, or a run that finishes later would start the loop again.
- bad-scope · overlap  — fix the unreadable decision row · another session is running this loop.

## How to invoke — from the research project root
- `/loop`      RECOMMENDED: self-paced, runs step after step and ends itself.
- `/loop 2h`   one tick per interval (interval ONLY — `/loop 2h <prompt>` would bypass this file).
One loop per scope. It is LOCAL and session-scoped: keep the session open and the machine awake. Compaction
between or during ticks is safe (state is in the LEDGER, and this file is fed again in full); /clear or a fresh
conversation ends the schedule. For a laptop-closed run use cloud Routines (`/schedule`), not this template.
