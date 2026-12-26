---
name: loop-setup
description: "re:Harmoniz autonomous-loop wizard — one command from zero to a running loop: detects the scope, checks it declares at least one open decision, interviews you for the CONFIG choices, validates the experiment gate up front, writes .claude/loop.md, then starts the native /loop in the same invocation. Triggers: reharm loop setup, set up the autonomous loop, start the evolution loop, run the loop, 자율 루프 설정, 루프 설정, 루프 시작, 자율 모드 시작"
---

# reharm:loop-setup — Autonomous-Loop Wizard (setup → start, one command)

Turns the manual "copy `templates/loop.md`, fill CONFIG by hand, then run `/loop`" flow into one
interactive command. Everything mechanically derivable is derived; only real decisions are asked;
mistakes that would otherwise surface at tick N (`bad-scope`, `exec-blocked`) surface **now**; and
the loop is started in the same invocation — no second command.

This wizard is **manual and interactive by design**: the EVOLUTION.md §3/§4 override lives in the
loop.md it writes, not here. Autonomy begins only after the user has answered the interview and the
loop starts.

## Procedure

1. **Fast path.** If `<project>/.claude/loop.md` already exists AND its CONFIG block has no
   unfilled `«»` placeholders (one left at `EXP_TIMEOUT` is no reason to ask again — write `none` there: older
   wizards never filled it when experiments were off): diff it against
   `${CLAUDE_SKILL_DIR}/../../templates/loop.md`, all but the CONFIG values — the comment beside a value counts.
   - The old file says `never runs code` → sessions now run short trials in a throwaway folder (EVOLUTION.md §6.4),
     also with `RUN_EXPERIMENTS: no`. Say so before anything else and ask: *let them* / *keep it to reading*. The latter writes
     `Trials: disabled` in the scope `CLAUDE.md` §6. Then refresh the file, as below.
   - No difference → print the current CONFIG and ask (AskUserQuestion) —
     *start with this config* / *re-run the wizard* / *stop*. Start → go to step 7.
   - It differs (a copy from an older plugin) → say so, and recommend **refresh** as the default:
     rewrite the file from the current template keeping the shown CONFIG values, then go to step 7.
     The ledger lives outside this file, so a refreshed loop resumes where the old one stopped.
     Offer *start as-is* and *stop* as the alternatives.
2. **Detect the scope.** Scan the current project (depth ≤ 3, skip hidden dirs except `.claude`)
   for directories containing both `.raw/` and `wiki/`. Exactly one → confirm it; several → ask
   which (plus which, if any, is the `SIBLING_SCOPE` donor); none → stop and point to
   `reharm:root` (there is nothing to evolve yet).
2b. **Goal gate — the loop will not start unsteered.** Run
   `python3 "${CLAUDE_SKILL_DIR}/../../scripts/wiki-lint.py" --json` from the scope root and read
   its `decisions` block. `unparsed_decision_rows` non-empty (a row the linter could not read, or the
   template's placeholder left in) → **stop** until the row is fixed: the loop would stop on it
   (`bad-scope`) every tick. `decisions.open` empty (nothing declared, or every row `settled` or `superseded`) → **stop** and point
   to the scope `CLAUDE.md` `### Goal & Open Decisions` block (EVOLUTION.md §1/§10) — and to
   `/reharm:voicing` in topic mode, which proposes candidate questions for the owner to pick. This is
   not a warning here, unlike in the manual skills: an unattended loop auto-picks its own targets, and
   with no open decision to steer by it will spend real tokens on whatever it happens to find.
   A human can notice that in one session; a loop cannot. Show the open decisions and confirm them
   before continuing — they are what every tick is measured against.
3. **Derive, don't ask.** Compute and display — but do not question — the mechanical fields:
   - `LEDGER` = `<project>/.reharm-loop/<scope-name>.jsonl` (outside the scope, per EVOLUTION.md §8);
     create the folder
   - `STOP_ON` = reseed, change-strategy
   - `EXP_TIMEOUT` = `none` (step 5 asks for it when `RUN_EXPERIMENTS = yes`)
4. **Interview** (one AskUserQuestion call) — only what the arguments and step 2 left open; a value the
   user already gave is shown, not asked again:
   - `MAX_ITERS` — bounded 30 (recommended) / bounded, custom N / `inf`. It is a cost ceiling per run, not
     a target: the loop ends by itself once only the owner's work is left, and a question with two
     experiments takes about 15 ticks to get there
   - `RUN_EXPERIMENTS` — `no` (recommended until an answer has a crux only a pilot or measurement can retire) / `yes`.
     Say with the question that `no` does not stop a session's short trials in a throwaway folder (EVOLUTION.md §6.4);
     `Trials: disabled` in the scope `CLAUDE.md` does. `no` does keep the loop from opening the owner's data (§6.5), so
     its experiments are designed without a look at it
   - `SIBLING_SCOPE` — `none` / one of the other detected scopes (none detected → `none`, unasked)
   - Invocation mode — dynamic, self-paced (recommended: no idle time, no job left behind) / fixed interval
     (ask the cadence, e.g. `2h`; warn it ends only via the loop's own CronDelete)
5. **Experiment gate pre-check** (only when `RUN_EXPERIMENTS = yes`). Read the scope `CLAUDE.md`:
   - Workspace path (§2 Metadata) missing or nonexistent → ask for it now and record the answer there
     (an unattended tick cannot ask, so every run would end up filed for the owner instead); no
     workspace → set `RUN_EXPERIMENTS` to `no`.
   - Workspace exists, runner entry (§6 Toggles) set → report the external-runner lane.
   - Workspace exists, runner entry blank → report the default lane: experiment-design records the
     plugin's **runner-worker** (`templates/runner-worker.md`) as each node's `runner:`, and the loop
     launches it as an isolated background sub-agent that operationalizes (dry-run first) and
     executes in the workspace (the template's ACT, EXECUTE). An empty workspace is fine.
   - A `planned` node says `designed without a look at the data` → run `/reharm:experiment-design` on its target before the start: the look goes out now, and the node is rewritten.
   - Then ask `EXP_TIMEOUT` (second AskUserQuestion: e.g. `2h` / `8h` / `none`; with `none` a run
     that hangs is waited for without limit).
6. **Write `.claude/loop.md`.** Copy `${CLAUDE_SKILL_DIR}/../../templates/loop.md` **verbatim** — with
   `cp`, never by retyping it — then edit only the CONFIG `«»` values. Never edit any other section — the rest
   is the contract, and re-running this wizard after a plugin upgrade is how template fixes
   propagate. Before overwriting an existing file, show the CONFIG diff and require explicit
   confirmation; if `<LEDGER>.lock` exists, is younger than ~1h and names another session, stop — a loop may
   be mid-flight.
7. **Start the loop — same invocation, no second command.** First say this once: a permission prompt
   stops an unattended loop until somebody answers it, so run it in auto mode (Shift+Tab switches) or
   with the tools it needs already allowed (nobody can list the commands of a trial beforehand: auto mode, or
   `Trials: disabled` in the scope). Then invoke the native loop via the Skill
   tool: dynamic → `Skill(skill: "loop")` with empty args; interval → `Skill(skill: "loop",
   args: "<cadence>")` (the cadence ONLY — any prompt text would bypass loop.md). Then follow the
   instructions it returns: they schedule the pacing and run the first tick immediately.
8. **Smoke-check the first tick.** Confirm (a) the tick actually worked from `.claude/loop.md`
   (its CONFIG/LEDGER visibly drove the turn) and (b) the next firing is armed — a ScheduleWakeup
   (dynamic) or the recurring cron job (interval). If loop.md was ignored or no next firing exists,
   the build's loop feature gates are off — say so plainly and stop; do not fake a loop by hand.
   Close by telling the user: keep the session open and the machine awake; to stop it early, tell the
   loop to stop and it ends itself explicitly (cancels the scheduled tick, and CronDeletes its own job if it
   made one); mid-run compaction is safe, `/clear` kills it.

## Constraints

- **CONFIG only.** The wizard fills `«»` placeholders; every other line of loop.md ships verbatim
  from the plugin template.
- **Never overwrite silently.** An existing `.claude/loop.md` is replaced only after showing the
  CONFIG diff and getting explicit confirmation; another session's fresh `<LEDGER>.lock` stops the wizard.
- **Validate at the boundary.** A scope without `.raw/` + `wiki/` is rejected here, not at tick 1;
  a scope with no open decision is rejected here, not after N ticks of unsteered hardening; an
  impossible experiment gate is surfaced here, not at iteration N.
- **One scope per loop.** If the user wants a second loop, it must target a different scope
  (the ledger lock enforces this at runtime anyway).
- **This skill decides nothing about knowledge.** It writes configuration and starts the loop;
  all target/verdict/seed decisions remain the loop template's documented override.
