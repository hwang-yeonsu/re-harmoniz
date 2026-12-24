# re:Harmoniz

**English** · [한국어](README.ko.md)

[![latest version](https://img.shields.io/github/v/release/hwang-yeonsu/re-harmoniz?label=version&sort=semver&color=blue)](https://github.com/hwang-yeonsu/re-harmoniz/releases)

> **A research loop that answers practical questions** — a Claude Code plugin (`reharm`).

**re:Harmoniz = re·search + re·harmoniz·ation.** Hold the *question you need to act on* fixed and rework the **answer** beneath it — its verdict, its conditions, the evidence under them — generation after generation. (The name borrows *reharmonization* from music: the question is the melody, the answer is the harmony under it — keep the melody, rework the harmony.)

**The answer comes first, and research exists to improve it.** You declare the practical questions a scope exists to answer — typically *"under context A, is approach B a reasonable way to get G?"* Each one gets a **living answer** on day one: a provisional verdict, its options, and the few **cruxes** that would flip it. Every session digs the crux worth the most, revises the answer, and red-teams the revision the way practice would; an answer that survives gains a generation. Objections become conditions on the verdict — they never shrink the question. Progress is measured in cruxes retired, verdicts moved and decisions settled — not in how much the wiki knows.

It's all plain Markdown you own. The entire protocol is one file: [`EVOLUTION.md`](EVOLUTION.md).

## Why not just a wiki?

Most knowledge tools — Zettelkasten vaults, Notion, "LLM wiki" note stores — **accumulate**: every note you add counts equally, and the pile only grows. re:Harmoniz is built for **engineering research**, where the point is to act, so it does what a note store cannot:

- **The answer exists from day one.** Each open question gets one living page — bottom line, confidence, options, cruxes, conditions — written before research digs anywhere and revised in place by every session. A provisional answer that says exactly what it is waiting on beats no answer, and it gives every session a target.
- **Research goes where it can move the verdict.** A session digs the one crux with the highest value of information (impact × uncertainty × reach), from four angles — direct evidence, practice, adjacent fields, counter-evidence. A crux only a pilot can retire goes to an experiment design; one that turns on your values goes to you.
- **Answers are attacked the way practice would attack them.** An isolated red team runs a premortem, steelmans the strongest alternative, and checks that the evidence transfers to your context. Objections are graded by what they do to the action — `fatal`, `condition`, `note` — and absorbed by changing the verdict, adding a condition or a staged step, or opening a crux — and every fatal goes back to one isolated re-judge; none is cleared in-context. The question is never shrunk to escape one.
- **Confidence means "how sound is it to act on this?"** It is recommendation strength, not evidence certainty, capped by the weakest open crux that could still flip the verdict. Make the recommended action the same whichever way a crux resolves — a pre-registered pilot whose kill criterion observes it, a hedge, a check run before acting — and that crux stops capping it (a condition nobody will check doesn't count): a cheap, reversible pilot can be a strong recommendation on weak evidence. Evidence certainty stays visible, crux by crux.
- **Every node earns its keep, and disagreement stays on the record.** Sources are kept whole, with what they imply for each question. A claim is minted only as the evidence ledger of a crux, refuted only for flaws that would change how it is used, and `pruned` — a status distinct from `deprecated` — once nothing rests on it. Contradictions live on *both* nodes until you adjudicate; nothing is deleted.
- **Progress is cruxes retired and verdicts moved.** The session evaluator counts those first. Three sessions where neither moves — however many red-team passes — return `change-strategy`: the answer is being polished, not advanced, and the fix is re-exploration, not another dig.

That's the difference: an engine that **answers practical questions** — not a note store, and not a truth engine either. A practical question split into ever-finer propositions, each graded for truth on its own, yields a wiki that is very sure of small things and silent on the question. v1 of this protocol made exactly that trade; 2.0 keeps the rigor and aims it at the answer.

## The loop

```
  declare the question       D1: for our ≤65B runs, replace 32-bit Adam with 8-bit?   (open)
      │
      ▼
  voicing                ── frame · reframes · landscape scan · options · cruxes
      │                     → day-one answer: provisional verdict, honest confidence, generation 1
      ▼
  pick the crux          ── top value of information: impact × uncertainty × reach — you pick
      │                     needs a pilot → experiment-design · needs your ruling → critique
      ▼
  dig & revise           ── isolated researchers: direct · practice · adjacent · counter
      │                     → the crux reading moves; verdict, conditions, confidence revised
      ▼
  red team               ── isolated lenses: premortem · alternative · transfer
      │                     fatal / condition / note → absorbed — never by shrinking the question;
      │                     any fatal → one isolated re-judge; none is cleared in-context
      ├─ passes ─▶ answer generation +1, every Unresolved: line cleared
      └─ a fatal survives the re-judge ─▶ verdict downgraded + Unresolved: line, generation kept
      │
      ▼   ↺ next session, next crux — until the answer is answerable
  answerable             ── you settle it (critique); its crux ledgers become prune candidates
```

Run a session whenever new material or new doubt piles up. Nothing is auto-decided: you pick the crux, you make the rulings only you can make — settling, values, reframes — and you decide what gets pruned. An answer is **answerable** once it has survived a red team (generation ≥ 2), no open crux could flip its verdict, no `**Unresolved:**` line stands, and no planned or running experiment would change it. (`**Unresolved:**` lines mark what no red team has cleared: a fatal still standing, or a verdict changed outside a session.)

## Skills

| Skill | What it does |
|---|---|
| `reharm:root` | Entry point. Scaffolds a scope — asking which practical questions it exists to answer — then lands material in it: throw in a repo URL, article, paper, pseudocode, note, or experiment report → it lands in `.raw/` and gets **one `sources/` page**: what it says, plus `## Implications` per open question (which option it supports or undermines, which crux it informs or raises, what transfers from another context). **No claims are minted at ingestion.** Each source is read by its own isolated sub-agent, so no source's framing leaks into another's. A bare topic with no source routes to `voicing`. |
| `reharm:voicing` | Direction exploration — before research digs anywhere, it maps where a question can go. **Question mode** frames it (context A, approach B, what "reasonable" means, the stakes); proposes reframes — wider, narrower, inverted — filed for your ruling, never applied; scans the landscape with isolated researchers (state of practice, alternatives, the reference class, neighbouring fields); lists the options and 3–6 cruxes; and writes the **day-one answer** at generation 1. **Topic mode** proposes 3–7 candidate questions; you pick which become decision rows. It mints no claims and does not red-team its own answer — the first session does that. |
| `reharm:reharmonization` | One evolution session — the namesake skill. **One question, one crux**: Retrospect → Target (the question, then the crux with the highest value of information; you pick) → Dig & revise (four isolated researchers — direct · practice · adjacent · counter — then the crux reading, verdict, conditions and confidence are revised) → Red team (three isolated lenses — premortem · alternative · transfer — objections graded `fatal` / `condition` / `note` by impact on the action; any fatal — or a condition absorbed by changing the verdict itself — gets exactly one isolated re-judge) → Record. Surviving the red team is the only way an answer gains a generation; claim refuters run only where a crux reading rests on one contested claim. |
| `reharm:modal-interchange` | Fusion pass — borrow from outside, like borrowing chords from a parallel mode. **Adjacent mode** finds two or three neighbouring fields that face the question's structural problem, researches them with isolated researchers, and appends what transfers to the answer's `## Adjacent evidence` — every row with *what transfers* and *transfers if* (the form crosses fields, the magnitude doesn't). **Cross-scope mode** borrows from a sibling reharm scope and mints a cited mashup carrying a `borrowed:` snapshot of the donor's state, so later donor drift surfaces as an objection instead of silent rot; the mashup lands in the answer as an `## Adjacent evidence` row too. Neither mode touches the verdict, the readings or the confidence. |
| `reharm:critique` | Owner rulings — the calls only you can make, in one short interview: **settle** a question whose answer is answerable, **rule on a crux** that turns on your values or risk appetite, **adopt or reject a reframe**, clear `**Unresolved:**` lines (accept one as a condition, or overrule it with a stated reason), resolve contradictions, and **prune or re-bind** claims nothing rests on. Answer-level items come first, one at a time; homogeneous bundles get one multi-select triage. Prunes are proposed — never automatic — with *bind to a decision* or *link to a crux* offered alongside, since a missing binding is often a gap rather than a dead branch. Rulings never raise a generation. |
| `reharm:pushing` | Orientation (read-only). Reads the scope's questions and each living answer's state — verdict, confidence and the crux capping it, open cruxes, staleness — and recommends the next move from a 17-row cascade: frame before researching (no questions → `voicing` topic mode; no answer or no crux table → `voicing`), settle what is answerable, prune, and route each crux to the one probe that can move it — a dig, a pilot, your ruling, a deep-research escalation — with the evidence behind it. Realizing value already earned outranks adding work. Changes nothing; you decide. |
| `reharm:experiment-design` | Pilot and field-experiment designer. For a crux **only a measurement or a pilot can retire** (or a claim stuck at the `hardened → evergreen` gate), it **pre-registers** the run: a hypothesis; a `## Decision at stake` pair naming what differs *outside the wiki* under each outcome (for a crux, the two verdict branches; if nothing differs, it redirects instead); a CONFIRM/REFUTE criterion fixed before the run (for a pilot, the **adopt** and **kill** criteria); and the conditions to record. Then it hands a plain-language goal to a runner — an external one you configure (e.g. `autoresearch`), or by default the plugin's **runner-worker**, an isolated sub-agent recorded on the node and launched later by you or the autonomous loop. Designs and records only; never runs code. |
| `reharm:ensemble` | Answer refresh. Folds everything the wiki **already holds** — new sources' implications, crux ledgers, field results, owner rulings — into one question's living answer: crux readings, conditions and bottom line. It never changes a crux's status and never raises confidence (it may lower it); if the evidence now points to another verdict it may rewrite it, but adds an `**Unresolved:**` line until a session's red team clears it. **No new research, no generation gained** — run it whenever you need the current best answer written down. With no answer yet, it recommends `voicing`. Update-in-place; no claim's state changes. |

> **Not sure which to run?** [`docs/SKILLS.md`](docs/SKILLS.md) is a friendly, situation-first guide — *"I want to X → run Y"* — that says what each skill does and won't touch. (Or just run `reharm:pushing` and it names the next move for you.)

## Usage scenarios

**Deciding whether to adopt a technique.** You need to answer *"for our runs, do we switch to this optimizer?"* — declare it as `D1` and run `reharm:voicing D1`. You get an answer on day one: a provisional verdict, the options (the status quo among them), and the three to six cruxes that would flip it, each with its cheapest probe. Each `reharm:reharmonization` session digs the crux worth the most, revises the answer and red-teams it (with nothing left to dig, it goes straight to the red team if the answer has yet to survive one or carries an `**Unresolved:**` line); a crux only your own pipeline can settle becomes a pilot with adopt and kill criteria pre-registered by `reharm:experiment-design`. Once it has survived a red team and nothing could still change it — no open crux that could flip the verdict, no `**Unresolved:**` line, no pending pilot — the answer is *answerable*, and you settle D1 in `reharm:critique`.

**Starting from a topic, not a question.** You know the area but not yet what to decide. `reharm:voicing` in topic mode scans the landscape — sub-areas, open problems, where practitioners are stuck, neighbouring fields — and proposes 3–7 candidate questions, each phrased as a decision with the context it presumes. You pick; only the picked ones become decision rows, and question mode then writes each one's day-one answer.

**A literature review aimed at a question.** Declare the decisions the review is meant to inform, then `reharm:root` the papers. Each lands whole — one source page, its assertions on record — with `## Implications` per question: which option it supports, which crux it informs, which new crux or option it raises. Where papers disagree on a point a crux turns on, a session mints that crux's evidence ledger, and the disagreement stays explicit until the evidence or your ruling in `reharm:critique` settles it. The `index.md` Questions table shows each question's verdict, confidence and open cruxes at a glance.

**Competitive / market analysis.** Seed vendor docs, benchmarks, and field reports. Sources are appraised for fitness, not hierarchy — a vendor benchmark is evidence about the vendor's setup — and the red team's `transfer` lens asks of every piece of evidence the verdict leans on whether it was observed in a context like yours. Real usage that later confirms or breaks a crux's reading is imported into that crux, with the conditions it held under.

**Borrowing from neighbouring fields.** Most practical questions were already answered somewhere nearby. When voicing frames a question, its scan looks at the reference class — *how did efforts like this go?* — every dig has an `adjacent` angle — the main channel — and `reharm:modal-interchange` in adjacent mode adds a dedicated pass across two or three fields that face the same structural problem (pushing suggests it when nothing else is pending). What crosses over is the **form** — a mechanism, a failure mode, a procedure — never the magnitude: every borrowed row records *what transfers* and *transfers if*, and a number the verdict needs becomes a crux to measure in your context. With two scopes — say one on *training* and one on *serving* — cross-scope mode mints a cited mashup instead and lands it in the answer the same way.

**Coming back to a scope cold.** Weeks later you reopen the scope and don't remember where it stands. `reharm:pushing` reads each open question's answer — verdict, confidence and the crux capping it, open cruxes, whether it is stale, its latest stagnation verdict — plus unlanded material and the prune queue, then names the next move — *frame a question* (`voicing`), *settle an answer that's now answerable* (`critique`), *design a pilot for a crux only a measurement can retire* (`experiment-design`), *refresh a stale answer* (`ensemble`), *dig the top crux* (`reharmonization`) — with the evidence behind each. It's read-only: it points, you decide and run the skill.

**Catching an answer that's busy but not moving.** Three sessions in, the answer keeps passing the red team, its wording keeps improving, lint is clean — and no crux has been retired, no verdict has moved. The session evaluator counts that pattern directly (*the answer is being polished, not advanced*) and returns `change-strategy`, and `pushing` says plainly that another dig on the same crux is not the fix: re-explore with `voicing` — reframe, widen the options, look across neighbouring fields — or admit the crux needs a pilot or your ruling.

<details>
<summary><b>A full walkthrough — one question across all eight skills</b></summary>

The scope is `Research_optimizers` (training-time optimization for your ML pipeline); a parallel scope, `Research_serving`, already exists for inference.

**⓪ Declare the question** — before any research, the scope `CLAUDE.md` says what it is for (`reharm:root` asks for this when it scaffolds the scope):

```markdown
### Goal & Open Decisions

**Goal:** cut the training pipeline's memory budget without losing model quality

| ID | Decision to settle | Status |
|---|---|---|
| D1 | For our ≤65B training runs, do we replace 32-bit Adam with 8-bit? | open |
```

Note the shape: a context (*our ≤65B runs*), an approach (*8-bit Adam*), and a thing you will do or not do. It is not *"is 8-bit Adam as good as 32-bit?"* — that is a question about the world. Every later step is measured against D1. (No questions yet? `/reharm:voicing <topic>` proposes candidates, and you pick.)

**① Land what you have — `reharm:root`**

```bash
cd 01_Projects/Project_A/Research_optimizers
/reharm:root https://github.com/bitsandbytes-foundation/bitsandbytes
/reharm:root "paper: 8-bit Optimizers via Block-wise Quantization (Dettmers et al., 2022)"
```

Each source lands in `.raw/` and gets **one** `sources/` page, written by an isolated sub-agent so no source's framing bleeds into another's. The paper makes perhaps twenty assertions; they stay on its page as plain-text `## key_claims` — on record, citable, costing nothing — and its `## Implications` say in a few lines what they mean for D1: *supports 8-bit at the scales it tested · raises a crux candidate: a stable-embedding layer was needed for stable training · says nothing about data like ours*. **No claims are minted.**

**② Frame it, answer it on day one — `reharm:voicing`**

```bash
/reharm:voicing D1
```

Voicing frames D1 — context A (≤65B runs, today's memory budget, the existing pipeline), approach B (8-bit optimizer states), what *reasonable* means here (memory saved against quality risk, effort, reversibility), the stakes (a config change you can revert: a two-way door) — and asks you once for what only you know. It proposes reframes — *wider:* "what cuts optimizer memory for our runs?", which admits sharded or factored optimizer states; *inverted:* "is the memory budget really fixed?" — and, since you want the inverted one considered, files it in `questions/` for a ruling. Four isolated researchers scan the state of practice, the alternatives, the reference class and neighbouring fields. Then it writes `deliverables/8bit-adam-answer.md` at **generation 1**:

```markdown
**Bottom line:** Adopt-if — switch ≤65B runs to 8-bit Adam if quality holds at our scale. Next: dig C1.
**Confidence:** low — capped by C1 · g1

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Does 8-bit match 32-bit quality on runs like ours? | no → reject | likely · low | [[8bit-optimizers-paper]] | open | dig |
| C2 | Does our model need a stable-embedding layer? | yes → adopt only with it | likely · medium | [[8bit-optimizers-paper]] | open | dig |
| C3 | How large an eval-loss gap is worth the memory saved? | sets the adopt threshold | not ruled yet · low | — | open | ruling: your threshold |
```

The rest of the page — `## Frame`, `## Options` (the status quo, 8-bit with and without the layer, sharded states), `## Adjacent evidence`, `## Answer`, `## Conditions & risks`, `## Next probes` — follows the same contract. A low day-one confidence is fine: a provisional answer that says exactly what it is waiting on gives every later session a target.

**③ First session — `reharm:reharmonization` (writes `E0001.md`)**

Phase B ranks the open cruxes by value of information — *impact × uncertainty × reach* — and routes C3 to you, since only your risk appetite can settle it; you pick C1. Phase C digs it with four isolated researchers: **direct** (a second, independent evaluation), **practice** (migration write-ups and issue threads from teams that switched), **adjacent** (how earlier precision cuts in training went — fp16 needed loss scaling before it was safe), **counter** (reports of degraded quality). Two sources now disagree, so the session mints C1's evidence ledger, `claims/8bit-adam-matches-32bit-quality.md` (`serves: ["D1"]`). C1's reading moves to *holds at ≤65B in two independent reports; untested on our data* · medium, and the answer is revised around it.

Phase D attacks the revision. The ledger goes to the claim refuters, who judge it *as used* — their `use:` line quotes C1's reading: the evidence lens finds the claim's wording broader than its evidence (the parity reports stop at 65B), but C1 relies only on the ≤65B part, so that comes back as a note, not a refutation.

The answer goes to three isolated red-team lenses. `premortem`: *every run was switched at once; one diverged weeks in, after the budget had been re-planned around the savings, and nobody could tell whether the missing stable-embedding layer was to blame.* `transfer`: *the parity evidence comes from public benchmark models; your data mix differs.* Both are `condition`s, absorbed into the verdict rather than by shrinking the question — it becomes *pilot 8-bit Adam, stable-embedding layer on, on one ≤65B run of our own; adopt if the eval-loss gap stays within tolerance, kill if it doesn't or training diverges.* `alternative` steelmans sharding the optimizer state, and the answer now says when that would win. Absorbing those conditions changed the verdict itself — *adopt-if* became *pilot* — and no lens has seen that verdict yet, so the three lenses are re-spawned once on the revised page. The re-judge returns no fatal, so the answer survives: **generation 2**. C1 stays `open` for now: the pilot's kill criterion would observe it directly, on our own run, but a pilot makes the answer robust to a crux only once `reharm:experiment-design` has pre-registered it and frozen that criterion (⑦). C2 stays `open` too: the layer is on as a precaution, but nothing in the pilot observes whether it is needed, and a condition nobody checks retires no crux. The header now names C3, the tolerance nobody has set.

**④ Borrow from neighbouring fields — `reharm:modal-interchange`**

```bash
/reharm:modal-interchange D1
```

E0001's dig already ran the adjacent angle; this is the extra, dedicated pass (pushing suggests it when nothing else is pending — you can run it any time). Adjacent mode restates D1 without its domain words — *low-precision state that fails first at a few sensitive layers* — and proposes fields that face the same problem: inference-time quantization and mixed-precision training. One isolated researcher per field, and the answer gains `## Adjacent evidence` rows like *what transfers:* sensitive layers need structural anchoring (per-channel calibration, layers kept at higher precision) · *transfers if:* our sensitive layers are the embeddings · *bearing:* supports keeping the stable-embedding layer (C2). The magnitudes those fields report don't transfer; a number the verdict needed would become a crux to measure here. The verdict, readings and confidence are untouched — the next session's `transfer` lens judges the additions. (With the sibling scope, `/reharm:modal-interchange Research_optimizers Research_serving` runs cross-scope mode instead: a cited mashup with a `borrowed:` snapshot of the donor's state, landed in the answer as an `## Adjacent evidence` row too.)

**⑤ Rule on what only you can — `reharm:critique`**

Critique puts C3 to you, and you rule that *a gap within 1% of the 32-bit baseline is worth the memory saved* — written into the crux row as its reading (`owner ruling, <date>`) and marked `resolved`. Critique then recomputes confidence by the cap: the weakest open cruxes are now C1 and C2, both read at medium, so confidence rises from `low` to `medium`. The verdict itself — pilot — does not change, so no `**Unresolved:**` line is needed. The *inverted* reframe from ② you reject; the proposal is archived with your reason. Note what critique never does: raise a generation. Answers earn generations only by surviving the red team in a session.

**⑥ Refresh the answer — `reharm:ensemble`**

Your ruling makes the answer stale, so ensemble folds what the wiki already holds into the rest of the page: the bottom line now names the 1% threshold, and `## Answer`, `## Conditions & risks` and `## Next probes` are rewritten around the ruling and the adjacent rows. It changes no crux's status and no confidence — your ruling moved those — and gains no generation. (Had the evidence pointed to another verdict, it could have rewritten it, but only with an `**Unresolved:**` line for the next session's red team to clear.)

**⑦ Pre-register the pilot — `reharm:experiment-design`**

```bash
/reharm:experiment-design D1/C1
```

The pilot's criteria are frozen before it runs. The decision at stake is the two verdict branches — CONFIRM → switch ≤65B runs to 8-bit Adam; REFUTE → keep 32-bit and re-plan the memory budget. **Adopt** if the eval-loss gap stays within 1% with the layer on; **kill** if training diverges or the gap exceeds it; record the conditions (model size, data, hardware). Then it hands a plain-language goal to a runner — an external one you configure, or the plugin's default runner-worker — and stops: it designs and records, and never runs code. It changes no crux's status either, but with the kill criterion frozen, a session may now mark C1 `robust`.

**⑧ Dig while the pilot runs, then import the result — `reharm:reharmonization` (writes `E0002.md`, `E0003.md`)**

You start the pilot. While it runs, the next session targets C2, the one crux a dig can still move. Phase C digs it — practice reports and the adjacent rows agree the layer is needed for runs like ours, so C2 is `resolved` — and, with the pilot now pre-registered, marks C1 `robust`: the frozen kill criterion observes it on our own run, and the verdict states the action for both outcomes. With no open crux left, nothing caps confidence: it rises to `high` — the header reads *robust to every open crux* — though C1's reading is still medium. The red team finds nothing fatal — its `transfer` lens checks the adjacent rows' *transfers if* against the frame — so the answer survives again: **generation 3**. It is not answerable yet: the running pilot could still change the bottom line.

The pilot's report lands in `.raw/experiments-results/` and `reharm:root` gives it a `sources/` page. The next session imports it — an import-only session, so it may skip the dig — and judges it against the **pre-registered** criterion: the gap stayed within 1%, so CONFIRM — C1 is `resolved`, its ledger gains a `## Field Evidence` entry with the conditions the result held under (≤65B, our data, the layer on), and the experiment node flips to `imported`. The verdict becomes *adopt 8-bit Adam with the stable-embedding layer for ≤65B runs*, and the red team finds nothing fatal: **generation 4**. It has survived a red team, no open crux could flip it, no `**Unresolved:**` line stands and no experiment is live: it is answerable, and now it says *adopt*.

**⑨ Settle it, then prune what carried it — `reharm:critique`**

Critique lists answerable answers first. You act on this one and settle D1: the row flips to `settled` (with your confirmation — the row is yours). C1's ledger now serves only a settled decision, so it becomes a prune candidate, and you prune it: `status: pruned`, body verbatim, generation intact, inbound links still resolving, plus a one-line reason that opens with the status it was cut from — so if D1 ever reopens, it flips straight back.

**What you read between sessions:** `index.md` (the **Questions** table first — each question's verdict, confidence, generation and open cruxes — then the census of crux ledgers), `hot.md` (what just changed), and `meta/evolution/E####.md` (why each change happened; its `## Decision movement` says whether the verdict moved and which cruxes retired) — or run `reharm:pushing` to read them for you and name the next move (read-only).

</details>

## Install

```bash
# from GitHub
claude plugin marketplace add hwang-yeonsu/re-harmoniz
claude plugin install reharm@re-harmoniz

# or from a local clone
claude plugin marketplace add /path/to/re-harmoniz
claude plugin install reharm@re-harmoniz
```

**Enable per project (recommended).** Installing only makes the plugin *available*; **enablement decides where `/reharm:*` exists**, resolved per project root. Keep it off at user level and switch it on only in repos that actually hold research wikis — `<repo-root>/.claude/settings.json`:

```json
{ "enabledPlugins": { "reharm@re-harmoniz": true } }
```

Update later with `claude plugin update reharm@re-harmoniz`.

**Upgrading from 1.x?** Nothing needs migrating: pre-2.0 scopes, claims, deliverables and evals stay valid, and the new lint signals are warnings. A scope with no open decision yet (one that predates the decision block) starts with `/reharm:voicing` in topic mode: it proposes candidate questions from what the scope already holds, and you pick the rows. Then run `/reharm:voicing D1` once per open decision (`wiki-lint.py` lists them under `open_decision_without_answer`, or under `answer_missing_cruxes` for a pre-2.0 deliverable already keyed to the decision) — it writes that question's living answer, or converts the old deliverable in place. A pre-2.0 deliverable keyed to a `questions/` page that asks the same question is found too: voicing re-keys it to `D1` and converts it rather than writing a second answer. Expect `unassigned_claims` to list every pre-1.0 claim once the first row exists — none carries `serves:` yet. Existing claims keep their state; those no crux cites become prune candidates, proposed and never auto-applied. If you use the autonomous loop, refresh `.claude/loop.md` before the next unattended run — re-run `/reharm:loop-setup`. Details in [`CHANGELOG.md`](CHANGELOG.md).

Requirements: Claude Code + Python 3 (stdlib only — frontier scorer and wiki linter). Web search uses native tools; for private material set `Web search: disabled` in the scope's `CLAUDE.md` — no researcher is spawned, and every scan and dig re-reads only what the scope holds. *Optional:* `npm install -g defuddle` gives cleaner, token-leaner web-page extraction; `reharm` uses it when present and falls back to native WebFetch otherwise (`EVOLUTION.md` §6).

## A scope, inside

A **scope** is a self-contained folder — three things make it one:

```
Research_X/
├── .raw/            # immutable sources (papers, clips, dumps)
│   ├── experiments-results/ # field-origin — the scope's own experiment, pilot and real-world results
│   └── deep-research/       # reports returning from a deep-research escalation (§13)
├── wiki/
│   ├── deliverables/ # ★ living answers — one per question, the unit of evolution
│   ├── sources/     # one page per source: what it says + its implications for each question
│   ├── claims/      # evidence ledgers for cruxes (optional; pre-2.0 claims stay valid)
│   ├── mashups/     # cross-scope syntheses (reharm:modal-interchange)
│   ├── questions/   # open questions, reframe proposals — lifecycle: open → answered | escalated | archived
│   ├── experiments/ # pilot and field-experiment pre-registrations (design records)
│   ├── meta/evolution/  # session reports E0001.md…
│   └── index.md · hot.md · log.md · overview.md
└── CLAUDE.md        # scope config — incl. the Goal & Open Decisions block (templates/SCOPE_CLAUDE.md)
```

`sources/` = what a document says, and what it implies for each question (testimony on record). `deliverables/` = **the answer** — what to do about one question, why, and under which conditions; it evolves every session, a generation per red-team survival. `claims/` = the evidence ledger of one crux, minted only when a crux needs one (conflicting sources to adjudicate, a pilot result to import, a reading several questions lean on) — most cruxes don't.

The `CLAUDE.md` decision block is the load-bearing part: it decides which answers must exist, what sessions aim at, how deep claim verification goes, and what can be pruned. An open question with no answer, an answer with no crux table, or two pages answering one question is flagged by the linter (`open_decision_without_answer`, `answer_missing_cruxes`, `duplicate_answer` — warnings that never break `clean`). A scope without the block still works — every relevance rule simply stays inert, the linter tells you so, and `reharm:voicing` in topic mode proposes the questions.

## Fits the structure you already have

A scope is *just* `.raw/` + `wiki/` + `CLAUDE.md`, so it drops into any knowledge base — reharm doesn't care where the scope sits. One way to lay it out: research scopes nested inside a personal PARA / Obsidian vault, with project-bound research living under its project and general reference research under resources.

```
my-vault/                       # your knowledge-base root (e.g. an Obsidian vault)
├── 00_Inbox/
├── 01_Projects/                # time-bound work
│   └── Project_A/
│       └── Research_X/          # ← a reharm scope (research bound to this project)
│           ├── .raw/
│           ├── wiki/
│           └── CLAUDE.md
├── 02_Areas/
├── 03_Resources/               # durable reference
│   └── Research_Y/              # ← a reharm scope (general reference)
│       ├── .raw/
│       ├── wiki/
│       └── CLAUDE.md
└── 04_Archives/
```

That's only an example — use whatever structure you already have. (Since a scope is not a code workspace, point each one back to its real source-code path in the scope's `CLAUDE.md`.)

## Autonomous mode (opt-in)

Every skill above is **manual by design** — you pick the crux, you make the rulings (`EVOLUTION.md` "nothing is auto-decided"). When you want the loop to run *unattended*, the plugin ships a template that deliberately trades that away: [`templates/loop.md`](templates/loop.md). What it will **not** trade away is your rulings. The loop never writes, settles or supersedes a decision: with no open decision it stops cleanly (`no-decisions`) rather than picking its own target — a loop that invents its own goals optimizes whatever it happens to find. It drafts day-one answers (`voicing`, question mode only), but the reframes and candidate questions it finds are filed for you. Owner-only work — settling an answerable question, a crux that turns on your values or risk appetite, a run the loop cannot make, an escalation, a reframe, the claims it may not prune — is filed once in `questions/` under a fixed name and passed over. **Everything else keeps moving**: steps follow each other without a pause, none of them asks you anything, a failed step is retried, a stalled answer gets its remedy, what still does not move is passed over so the rest can go on, and a finished experiment wakes the loop by itself. When no open decision has work the loop may do, it lands unprocessed `.raw/` material, refreshes a stale answer, runs a fusion pass, or waits on a run it launched — and otherwise stops (`awaiting-owner`, or `stuck` when something had to be passed over) with a list of what waits for you. Rule on it with `/reharm:critique`; `/loop` picks up from there. Copy it to your research project's `.claude/loop.md`, fill in the `CONFIG` block, and the native `/loop` command re-runs **one iteration per firing** — `reharm:pushing` picks the next move, then the recommended skill executes, with the main session standing in for your approvals.

The quickest path is the bundled wizard — **one command from zero to a running loop**:

```bash
/reharm:loop-setup       # detects the scope, checks it declares an open decision, interviews for CONFIG,
                         # validates the experiment gate, writes .claude/loop.md, then starts the
                         # native /loop — all in one invocation
```

No hand-copying needed — the wizard writes `.claude/loop.md` for you. Manual setup (copy the template, fill CONFIG yourself) remains a valid alternative. Either way the file is a point-in-time copy owned by your research project: plugin upgrades never touch it, so re-run the wizard afterwards to refresh it (your CONFIG is shown and kept, the ledger carries over, and your scope/wiki needs no migration). The loop then runs as:

```bash
# from the research project root — /loop with no prompt (bare or interval-only) reads .claude/loop.md
/loop                    # recommended — dynamic, self-paced: step after step, stops itself when only your work is left
/loop 2h                 # supported — fixed cadence; ends itself by deleting its own cron job (interval only, no prompt)
```

It is **opt-in and lives outside the plugin core** (a project-local file, not a skill) precisely because it overrides the no-auto-decide rule. Safeguards are built into the contract: a per-scope lock, a ledger kept *outside* the scope (`EVOLUTION.md` §8), one crux per iteration (auto-picked by value of information), reversible `deprecate` (never delete), and double logging (`E####.md` + a ledger line naming the `targets` touched) for audit. Real experiment execution stays gated — it runs only when `RUN_EXPERIMENTS=yes` **and** the scope's code-workspace path exists (§12), and the run itself is an isolated background runner sub-agent (the plugin's runner-worker by default, or your configured external runner) that reports into `.raw/experiments-results/`; otherwise the experiment gets only its design + handoff, filed for you.

**Where it runs:** `/loop` is **local and session-scoped** — the Claude Code session must stay open and the machine awake for it to fire (a closed/sleeping laptop will not run it). The template runs in either mode: a bare `/loop` (**dynamic**, self-paced — recommended: steps follow each other without a pause, and no recurring job is left behind) or an interval-only `/loop 2h` (**fixed cadence** — the loop must actively delete its own cron job to end; a missed delete keeps firing no-op ticks until you CronDelete the job or it expires). Run it in auto mode, or with the tools it needs already allowed: a permission prompt stops an unattended loop until somebody answers it. Never pass a prompt together with the interval — a prompt bypasses `.claude/loop.md`. Mid-run compaction is safe (state lives in the ledger; the next firing re-reads the file in full), while `/clear` kills the schedule. For a fixed wall-clock schedule (e.g. nightly) or a laptop-closed, unattended run, use cloud [Routines](https://code.claude.com/docs/en/routines.md) (`/schedule`), which execute on Anthropic-managed infrastructure — not `/loop`. The template header is the terse contract; the **[autonomous-loop guide](templates/loop.guide.md)** is the full long-form explanation (what it is, why, how it's verified, the execution model, and the exact commands).

## Language

Your answers, notes, claims, and reports are written in **your language** (Korean fully supported — see `EVOLUTION.md` §9 for the search conventions that make it work); section headings and frontmatter keys stay English so the tools can find them. System docs (this README, `EVOLUTION.md`, the skills) are English.
