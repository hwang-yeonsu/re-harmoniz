# re:Harmoniz Autonomous Loop — Guide

A companion to [`templates/loop.md`](loop.md): what the autonomous loop is, why it
exists, how to verify it runs the way it claims, **where it actually runs**, and the
exact commands to start it. The template file itself is the terse contract; this is the
long-form explanation. (Korean: [`loop.guide.ko.md`](loop.guide.ko.md).)

---

## What it is

The 0.7.0 release adds **one file** — `templates/loop.md`. Copy it to a research
project's `.claude/loop.md`, and whenever you run `/loop` from that folder, Claude Code
re-feeds the file and advances the evolution loop **one step at a time**.

Each step is three moves:

1. **JUDGE** — the active decision is resolved first, then `reharm:pushing` inspects the scope (each open question's living answer and its open cruxes, prune queue, lint health,
   last stagnation verdict) **read-only** and names the next action.
2. **ACT** — exactly one recommended skill runs: `root` / `voicing` (question mode) /
   `reharmonization` / `critique` / `modal-interchange` / `experiment-design` / `ensemble`.
   The main session stands in for every approval the skill would normally route to you.
   (What it never takes: a §13 deep-research escalation, and owner-only work — settling an
   answerable question, ruling on a values crux, adopting a reframe. Those are filed for you.)
3. **RECORD** — one JSONL line is appended to the loop ledger.

Everything that is not yours to decide keeps moving: the next step starts when the last one
ends, no step asks you anything, and the loop stops only when what is left is yours.

It is **not an extra skill**. It is a project-local template that *drives* the existing
skills through the native `/loop` command. The plugin's skill set is unchanged.

---

## Why it exists

re:Harmoniz's skills are all **"nothing is auto-decided"** by design
(`EVOLUTION.md` §3/§4): you pick the targets, you adjudicate the verdicts. That manual
discipline is the constitution that protects knowledge quality.

But unattended operation is sometimes what you want (overnight batches, long-horizon
accumulation). So this template **deliberately gives that up** — and isolates the
override in a **project-local file, not a plugin skill**, so the plugin core stays
clean. The result: the skills still obey the constitution, and the override only
runs because *you* copied the file in. Everything it does is reversible
(`deprecate` = a status flip, never a delete) and double-logged (`E####.md` + the
ledger) for after-the-fact audit.

---

## The cycle — one firing, 7 + 1 steps

Run exactly once per firing, in this order:

| # | Step | What happens |
|---|------|--------------|
| 00 | **ARM** | Dynamic mode: the first call of every tick schedules the next one, 60 s ahead. A wakeup fires only once the running turn is over, so the next tick starts when this one ends — also when this one dies on an error. Your own `/loop` also marks the start of a run in the ledger. |
| 01 | **LOCK** | `<ledger>.lock` holds the start time and the session ID. Another session's fresh lock → `STOP("overlap")`. This session's own lock means an earlier tick died half-way, so the tick takes it over; so does anyone after ~1 h. From ACT on the lock also names the action, so that tick is on record. |
| 02 | **LOAD** | Read the ledger tail: the last result, and `N` = iterations in this run (since your last `/loop`, waits not counted). A tick that died counts too, and as one failure of what it was doing. `N ≥ MAX_ITERS` → `STOP("count-reached")`. |
| 03 | **JUDGE** | Find the one action `R`. (a) An unreadable decision row → `STOP("bad-scope")`; no open decision → `STOP("no-decisions")`. (b) Experiments: import a landed result first; launch a run that was lost (it ended without a report) once more; abandon and file one lost twice in one run or past `EXP_TIMEOUT`; launch a `planned` one the gate allows, or file it — one run at a time. (c) No open decision has work the loop may do → idle work: land unprocessed `.raw/` material, refresh a stale answer, run a fusion pass, wait for a running experiment — else file the owner notices and `STOP("awaiting-owner")` (`"stuck"` if something was passed over). (d) Otherwise `/reharm:pushing` names `R`; owner-only rows are filed and passed over. A stagnation verdict first gets its remedy, once; if the next session still earns it, that decision is passed over. |
| 04 | **ACT** | Perform **exactly one** action for `R`, auto-deciding every choice per the DECISION POLICY. A skill that would ask you never does inside a tick: the policy answers, or the item is filed for you. Sub-agents run in the foreground, so the tick ends when they are done; only an experiment runs in the background. An action that fails is retried by the next tick; when it fails again, that item is passed over. |
| 05 | **RECORD** | Append one JSONL line to the ledger. This is the loop's **only** state. |
| 06 | **UNLOCK** | Remove `<ledger>.lock`, if it is still this session's. |
| 07 | **NEXT ↺** | Dynamic mode: the next tick is already scheduled, so the turn just ends. Two cases replace that wakeup: a wait for an experiment (1800 s, because the finished run wakes the session itself), and `ScheduleWakeup(stop: true)` **to end**. Interval mode: do nothing to continue (the cron re-fires), or **CronDelete the loop's job to end**. A stop closes with a report: why, each question's verdict, and what waits for you. |

---

## Does it run as intended?

The loop's reliability rests on one thing: the way it's written has to match the way
the native `/loop` command *actually* behaves. It does — point by point:

| What native `/loop` actually does | How `loop.md` is designed for it |
|-----------------------------------|----------------------------------|
| `/loop` with no prompt — bare **or** interval-only (`/loop 2h`) — reads `.claude/loop.md`. | The template is copied to exactly that path. |
| It **cuts `loop.md` at 25,000 bytes**. | The template stays well under that, and a test in the plugin's repo guards it: past the cut sit the steps that unlock and end the loop. |
| It re-reads the file **every firing** (full text on the first fire / after an edit / post-compact, else a short reminder while the full text stays in context) — it does not rely on prior chat memory. | State is recovered from the **ledger tail**, not from the conversation. The file is self-contained. |
| `dynamic` mode self-paces via a scheduled wakeup; `stop: true` — or arming none — ends the loop. | Step 0 arms it with `prompt = <<loop.md-dynamic>>` (the sentinel the runtime re-expands to this file — not the string "/loop"); a stop cancels it. This is how `MAX_ITERS` and stop conditions are enforced. |
| A session has one pending wakeup: arming again replaces it. It never fires into a running turn, it survives a turn that ends on an error, and an interrupt by you cancels it. | So one call at the start of a tick is enough: the next tick follows at once, a crashed tick is followed too, and a loop you interrupted stays stopped. One exception: an experiment it launched wakes the session when it ends, so while one is running tell the loop to stop instead of pressing Esc. |
| The wakeup delay is bounded (1 min – 1 h; the runtime rounds it to about 1–2 min at the short end). | The next tick is armed at the minimum. Idling between ready steps saves nothing, and past the prompt cache's lifetime it makes the next tick dearer. |
| A finished background sub-agent or command wakes an idle session at once. | Waiting for an experiment needs no polling: its completion is a firing, and the 1800 s timer is only the fallback. |
| An **interval-only** `/loop 2h` also reads `.claude/loop.md`: it schedules a recurring cron whose prompt is the `<<loop.md>>` sentinel, re-expanded from disk each fire — but the cron keeps firing until the job is deleted. | So interval mode is **supported**: step 7 ends the run by finding the loop's own cron job (CronList) and **CronDelete**-ing it. Dynamic stays the default: it does not idle between steps, and it leaves no recurring job behind. Never pass a *prompt* with the interval — `/loop 2h <prompt>` bypasses loop.md entirely. |
| Two instances could run the same file at once. | Step 1 **LOCK** rejects a second concurrent run with `STOP("overlap")`. One loop per scope. |

---

## Execution model — where it runs, and what must stay awake

**This is the most important operational fact, and the easiest to get wrong.**

Claude Code's `/loop` is **local and session-scoped** — *not* an OS-level cron daemon
and *not* a cloud job. Straight from the docs:

> "Tasks only fire while Claude Code is running and idle. Closing the terminal or
> letting the session exit stops them firing."

Mechanically, the scheduler lives in the live CLI process's event loop — it checks every
second for a due task and fires it *between turns* (never mid-response). So "idle" means
*alive and waiting for input*, **not** asleep: if the terminal closes, the process exits,
or the machine sleeps and the OS suspends the process, nothing fires.

So for this template (it runs as a bare `/loop`, or an interval-only `/loop 2h`):

- The **Claude Code session must stay open** (terminal or `claude.ai/code` session). Close it and the loop stops.
- The **machine must stay powered on and awake**. The loop runs inside the local CLI process; a closed/sleeping laptop does not fire it.
- A loop **expires 30 days** after it starts (7 days before Claude Code 2.1.330). `claude --resume` / `--continue` restores an interval loop's job; a dynamic loop is restarted by running `/loop` again. A fresh conversation clears both.

So even a self-paced run only advances while the machine is awake — it is **not** the
always-on guarantee a system `cron` or a cloud Routine gives.

### If you need a laptop-closed, unattended run

Use a different mechanism — **not this `/loop` template**:

| Mechanism | Session open? | Machine awake? | Runs on | Min interval | Notes |
|-----------|---------------|----------------|---------|--------------|-------|
| **`/loop`** (this template) | **Required** | **Required** | Local CLI process | ~1 min | 30-day expiry; this is what the template targets |
| **Routines** (`/schedule`) | Not required | **Not required** | Anthropic cloud | 1 hour | Survives a closed laptop; fully autonomous (no prompts); research preview |
| **Desktop scheduled tasks** | Not required | Required | Local machine | 1 min | Needs the Desktop app + an awake machine |
| **GitHub Actions** (`schedule:`) | Not required | Not required | CI infrastructure | per-cron | No local machine at all; runs in your repo's CI |

For a genuine nightly-while-closed loop, the right tool is **cloud Routines**, which run
on Anthropic-managed infrastructure. Note that this template is a `/loop` file, so it
does **not** itself run as a Routine — porting the loop logic into a Routine prompt is a
separate exercise and currently out of scope for the template.

(Requires Claude Code with `/schedule` support — v2.1.81+. Routines are a research
preview; limits and the API may change. Sources:
[scheduled-tasks](https://code.claude.com/docs/en/scheduled-tasks.md),
[routines](https://code.claude.com/docs/en/routines.md).)

### Compacting mid-run is safe (`/clear` is not)

A long run **will** hit context compaction, and the loop is built for it:

- The pending wakeup / cron job lives in the **CLI process**, not the conversation
  context — compaction (auto, or a manual `/compact` typed between ticks) does not
  touch the schedule.
- The runtime resets its "loop.md already delivered" marker on compaction, so the
  **next firing re-feeds the full loop.md text** instead of the short reminder.
- The loop's state was never in the chat to begin with — every firing recovers `N`
  and the last decision from the **ledger tail**.

So nothing special is needed: let auto-compact happen, or `/compact` manually while
the loop is idle between ticks, and the next tick continues where the ledger says.
Auto-compact is **on by default** (`autoCompactEnabled` defaults to true) and runs
inside each turn's query pipeline — a tick that crosses the context threshold compacts
itself *before* calling the model, with nobody at the keyboard. Just verify it hasn't
been turned off (`/config` → Auto-compact; no `DISABLE_AUTO_COMPACT` in the
environment). Do **not** try to force a compact every tick: compaction is lossy
summarization, and it would invalidate the cached prompt prefix the loop's cost model
leans on — the threshold trigger is the right cadence.
What is **not** safe is `/clear` (or starting a fresh conversation): that clears the
scheduled tasks themselves and the loop dies silently — restart it with `/loop`.

---

## Safeguards

Autonomy without an undo button is reckless; the contract bakes these in:

- **It cannot invent its own goal.** Every tick reads the scope's declared decisions and steers by one of them; with none open it stops cleanly (`STOP("no-decisions")`) instead of picking a target. The loop may settle nothing and declare nothing — a loop that writes its own goals optimizes whatever it happens to find, and that is precisely the failure an unattended run cannot notice. It may draft a day-one answer (`voicing` question mode), but reframes and candidate questions it finds are filed for you, never applied.
- **Owner rulings stay yours.** Settling an answerable answer, ruling on a crux that turns on your values, priorities or risk appetite, a run the loop cannot make (the gate is closed, only you can run it, or it came back blocked, timed out or was lost twice in one run), escalating, adopting a reframe — each is filed once in `questions/` under a fixed name and skipped, never done. The rest of the scope keeps moving; when nothing else is left the loop stops (`STOP("awaiting-owner")`) and lists them. Rule on them with `/reharm:critique`, then `/loop` picks up from there with a fresh iteration count.
- **It cannot spin, and one stuck item does not end the run.** A stagnation verdict gets its remedy once (re-exploring the question, re-aiming, or a wider scan); a failed action, or one its tick died on, gets one retry. What still does not move is passed over for the rest of the run, recorded in the ledger (`passed`) and named in the closing report, while the loop goes on with everything else, that question's measurements included. When nothing else is left, or a tick dies twice in a row before it has even chosen its action, it stops (`STOP("stuck")`); your next `/loop` tries those items again.
- **Pruning is conservative when unattended.** The loop auto-prunes only the unambiguous case (every decision a claim serves is `settled`, or a design decision collapsed its branch). It never auto-prunes an *unassigned* claim (a missing `serves:` is usually a binding gap), a *stale* one (bound to a superseded decision), or a *crux-less* one (no open crux cites it) — cutting those would hide work rather than shed it. They are filed in `questions/` for a human, and both counts land in the ledger (`pruned`, `needs_binding`).
- **Per-scope lock** — `<ledger>.lock` (the tick's start time and session ID) allows only one loop per scope; another session's concurrent firing exits with `STOP("overlap")`. Every stop unlocks before ending. A lock this session left behind is a tick that died, and is taken over at once; another session's is after ~1 h — so one crashed tick can't deadlock the scope.
- **External ledger** — the ledger lives **outside** the scope at `<project>/.reharm-loop/`. `EVOLUTION.md` §8 forbids in-scope state files, and keeping it out also means `wiki-lint` never flags it as an orphan.
- **Reversible deprecate** — discarding a node is a **status flip**, never a delete; the loop never raises a node's generation.
- **Double logging** — the skill writes `E####.md` *and* the loop appends a ledger line (including a `targets` field naming the nodes that iteration touched), so an unattended run can be retraced step by step.
- **One crux per iteration** — an unattended reharmonization tick digs exactly one crux, auto-picked by value of information (tie → lowest crux ID); the rest wait for the next tick. Small iterations stay auditable.
- **Manual-only rows stay manual** — the deep-research escalation recommendation (`EVOLUTION.md` §13) is never auto-taken: the loop skips that cascade row and moves to the next candidate. Escalation is a human decision by design.

---

## Experiment execution — one switch, two prerequisites

`experiment-design` always **designs** (pre-registers a `planned` node + a `## Handoff`
block). Whether the *real* experiment then launches comes down to **one switch you set**
— `RUN_EXPERIMENTS` in CONFIG — plus **two prerequisites the loop checks automatically**
at launch time (they are facts about your scope, not decisions):

```
you set        RUN_EXPERIMENTS = yes            ← the only knob; no = no experiment runs
auto-checked   the code-workspace path exists   (scope CLAUDE.md §2 / §12)
auto-checked   a runner is recorded             (node  runner:  — experiment-design records
                                                 the one in scope CLAUDE.md §6, else the plugin's
                                                 runner-worker, at design time)
```

If the switch is off or the workspace is missing, the experiment gets **only its DESIGN +
handoff**: the loop files the run for you (`run-<ID>-<C#>`), records `gate = "exec-blocked"`,
and goes on with the rest. With `RUN_EXPERIMENTS: no` it launches no experiment.

The switch is about your code workspace: with `no` the loop runs no experiment there and does not open
your data for a first look either (EVOLUTION.md §6.5). A session's own **trials** — a few minutes
of trying a step out in a throwaway folder (EVOLUTION.md §6.4) — run either way. To stop those,
put `Trials: disabled` in the scope's `CLAUDE.md`. A loop file from before 2.2 promises that `no`
runs no code at all; the loop keeps that promise until you renew the file with `/reharm:loop-setup`, which asks you first.

**Default runner — an empty workspace still works.** The manual protocol records the
runner entry point explicitly and never infers it (§12). With no external entry point
set, `experiment-design` records the plugin's **runner-worker doc**
(`templates/runner-worker.md`) in each node's `runner:` at design time — recorded,
never inferred, so §12's audit rule holds. At launch the loop spawns that worker as
**one isolated background sub-agent**: it OPERATIONALIZEs the pre-registration in the
code workspace — authoring the run under `<workspace>/.reharm-runner/<node-stem>/` and
**dry-running** it before the real run, the validation the design layer cannot do
(§12) — then EXECUTEs under the pre-registered Conditions and writes the report to
`.raw/experiments-results/`. Phase C judges it against the pre-registered criterion,
exactly as with an external runner. The sub never touches the wiki and never
adjudicates the crux or claim; the isolation is §5's pollution control applied to execution —
the runner never sees the session's mutation narrative, so a run cannot be bent toward
the result the session hopes for (and long experiment logs stay out of the loop
session's context). If the goal needs things the workspace cannot offer (data,
hardware, credentials, external services), the worker writes a *blocked* report instead
of forcing a run — Phase C files it as `abandoned` for a human to unblock. A run only you can make (a production
rollout, your own users) is recorded as `runner: owner`: it is pre-registered like any other, and the
loop files it for you instead of launching it. If part of it can be measured without you, that part is designed first.

**Limits only you can set.** When the pass/fail line depends on your tolerance and nothing in the scope
states it, the loop fixes a provisional one, files it as a `ruling`, and imports the raw values. It says
what follows on each side of that line; the verdict does not turn on it until you have ruled. Your value
then replaces it, also in a run that is still waiting.

**Launching is fire-and-return.** The loop launches the run in the background
(`run_in_background`, or submits it to the external runner) and **does not wait** — blocking
would hold the per-scope lock for the entire run and freeze every other iteration. It flips the
node to `status: running`, records the launch time and session in it, and ends the iteration. The result lands
asynchronously in `.raw/experiments-results/`; the loop never judges the raw result — a later
`reharmonization` Phase C imports it against the pre-registered criterion and flips the node to
`imported` / `abandoned`.

**Collecting the result.** The finished run wakes the session by itself, and the next tick imports it.
Until then every tick first checks for a landed result, and the loop keeps doing whatever other work
there is; with nothing else to do it waits on a 1800 s fallback timer. (A run the session cannot see —
submitted to another machine — is watched with a Monitor on `.raw/experiments-results/`. In interval
mode a running experiment is simply re-checked on the next tick.) One experiment at a time. A run
that ended without a report, for instance because the session was closed, is launched once more; the worker
picks up what is still going or already done, so closing the session does not cost you a long run. One lost
twice in one run, past `EXP_TIMEOUT` or back with a *blocked* report sets the node `abandoned` and is filed for you as
`run-<ID>-<C#>` with what it needs; if it is still going it is stopped first, with every process it started. The loop
goes on with the rest, and registers that run afresh only once you have answered the notice (`/reharm:critique`).

**A run you started by hand** is left alone and imported like any other when its report lands. Give its node the line
`Launched <date> by the owner`: a `running` node without one is filed for you once, asking whether it is still going,
since the loop launches nothing else meanwhile.

---

## Two invocation modes — dynamic (default) vs interval

The template runs under either `/loop` form — both re-read `.claude/loop.md` every firing,
and both enforce `MAX_ITERS` / `STOP_ON`. They differ in **who paces** and **how the run ends**:

| | **Dynamic** — bare `/loop` (recommended) | **Interval** — `/loop 2h` (interval only) |
|---|---|---|
| Pacing | Step after step without a pause; idles only while an experiment is all there is to wait for | Fixed cadence: exactly one tick per interval |
| How it ends | It cancels the one tick it has scheduled; if that call is missed, the next tick sees that the run is over and ends it | It CronDeletes its own cron job; while that fails, every interval fires a tick that does nothing but try again, until you CronDelete the job / it expires |
| Prompt to the runtime | `ScheduleWakeup` with the `<<loop.md-dynamic>>` sentinel | A recurring cron with the `<<loop.md>>` sentinel, created at invocation |
| Feature gates it rides | loop.md loading **and** the dynamic wakeup (two flags) | loop.md loading only (one flag) |

The loop tells the modes apart from the firing's own text — a dynamic tick says "re-arm
ScheduleWakeup", an interval tick says "the recurring cron fires the next tick automatically" (a
finished experiment's notification says neither, so the tick looks for its cron job) — so there is
still **no `MODE` field to configure**; the invocation is the single source of truth.

Two hard rules for interval mode: pass the **interval only** (`/loop 2h <prompt>` would use the
prompt *instead of* loop.md), and accept that a stop reason takes effect by an explicit
CronDelete. Dynamic remains the default recommendation: it does not idle between steps, and it leaves no
recurring job behind.

If you need a run that survives a closed laptop, neither mode helps — that is a job for cloud
**Routines** (`/schedule`), not this template; see Execution model above.

---

## How to use

The one-command path: run **`/reharm:loop-setup`** from the research project root. It detects the
scope, interviews you for the CONFIG choices, validates the experiment gate up front, writes
`.claude/loop.md` from this template, and starts the native `/loop` in the same invocation —
**there is nothing to hand-copy**; the `cp` + fill-CONFIG steps below are the manual *alternative*,
not a prerequisite.

Either way, know what the file *is*: `.claude/loop.md` belongs to the **research project** (the
plugin never installs or touches it — the override stays opt-in), and it is a **point-in-time copy**
of this template. Installing or upgrading the plugin does not update it. After an upgrade, re-run
`/reharm:loop-setup`: it shows your existing CONFIG, keeps it on confirmation, and rewrites the rest
of the file from the new template. The ledger is not part of the file, so the refreshed loop resumes
exactly where the old one stopped — and your scope needs **no migration** for template changes.

The manual equivalent, step by step:

```bash
# 1. Copy the template into your research project (where the scope lives)
cp templates/loop.md  /path/to/your-project/.claude/loop.md
```

```text
# 2. Fill in the CONFIG block, then leave it fixed.
SCOPE:           /abs/path/to/scope         # must contain .raw/ + wiki/
MAX_ITERS:       30                          # per run: N | inf
RUN_EXPERIMENTS: no                          # yes runs real code, gated above
EXP_TIMEOUT:     none                        # e.g. 8h; none = a run that hangs is waited for without limit
SIBLING_SCOPE:   none                        # donor scope for modal-interchange
STOP_ON:         reseed, change-strategy
LEDGER:          /abs/your-project/.reharm-loop/scope.jsonl   # OUTSIDE the scope
```

```bash
# 3. From the project root, /loop (bare or interval-only) reads .claude/loop.md
/loop                     # recommended — dynamic, bounded by MAX_ITERS / self-terminating
/loop 2h                  # supported — fixed cadence; ends itself by CronDeleting its own job
```

One loop per scope (the lock enforces it). To stop it early, tell the loop to stop — it ends itself
explicitly (cancels the scheduled tick, CronDeletes its own recurring job if it made one, and records the
stop, so an experiment that finishes later does not start it again). Keep the session open and the machine awake for the duration — or switch to cloud Routines for a
laptop-closed run. Compacting mid-run is fine (see above); `/clear` kills the loop.

---

## Limits & gotchas

- **Feature-gated — smoke-test first.** What this template rides on is gated by your Claude Code build (rollout flags, not a fixed version): `/loop` (bare or interval-only) reading `.claude/loop.md`, and — dynamic mode only — the self-pacing wakeup (`ScheduleWakeup`). If a flag is off, `/loop` ignores loop.md, or a dynamic run does a single tick and stops (the wakeup silently no-ops). Before trusting an overnight run, do a one-tick smoke test: run `/loop`, confirm the first turn actually loads this file (CONFIG + LEDGER) **and** that it arms a next wakeup (dynamic) or created the recurring cron job (interval). Both modes confirmed on Claude Code 2.1.357.
- **Not laptop-closed.** `/loop` needs the session open and the machine awake. See Execution model.
- **30-day expiry** (7 days before Claude Code 2.1.330).
- **Permission prompts stop an unattended loop.** Run it in auto mode, or allow the tools it needs beforehand; a prompt nobody answers holds the tick.
- **Keep your copy under 25,000 bytes.** Claude Code silently cuts `loop.md` there. Do not add notes to `.claude/loop.md`.
- **Interval mode: interval ONLY, and ending is on the loop.** `/loop 2h <prompt>` bypasses loop.md (the prompt wins), and a stop reason ends the run only through the loop's own CronDelete — if that call is missed/denied, no-op STOP ticks keep firing until you CronDelete the job / it expires. Dynamic mode has neither trap.
- **Compact ≠ clear.** `/compact` (and auto-compact) mid-run is safe; `/clear` or a fresh conversation silently kills the schedule.
- **One scope per loop.** The lock enforces it; point a second loop at a different scope.
- **Experiments stay gated.** With `RUN_EXPERIMENTS: no` — or `yes` but a missing runner/workspace prerequisite — an experiment gets only its design + handoff, by design; the loop files the run for you and goes on.
