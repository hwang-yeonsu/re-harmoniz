# A full example — one question, from first source to settled

**English** · [한국어](WALKTHROUGH.ko.md)

One practical question goes through all eight skills, so you can see what each step writes and what it asks of you. The tools and the paper are real; the findings and numbers are made up to show the flow.

New here? Start with the [Quick start](../README.md#quick-start). To look up one command, see [`SKILLS.md`](SKILLS.md).

## The loop at a glance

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
      │                     and a trial: what can be run in minutes is run, not only read about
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

## The example

The scope is `Research_optimizers` (training-time optimization for your ML pipeline); a parallel scope, `Research_serving`, already exists for inference.

## ⓪ Declare the question

Before any research, the scope `CLAUDE.md` says what it is for (`reharm:root` asks for this when it scaffolds the scope):

```markdown
### Goal & Open Decisions

**Goal:** cut the training pipeline's memory budget without losing model quality

| ID | Decision to settle | Status |
|---|---|---|
| D1 | For our ≤65B training runs, do we replace 32-bit Adam with 8-bit? | open |
```

Note the shape: a context (*our ≤65B runs*), an approach (*8-bit Adam*), and a thing you will do or not do. It is not *"is 8-bit Adam as good as 32-bit?"* — that is a question about the world. Every later step is measured against D1. (No questions yet? `/reharm:voicing <topic>` proposes candidates, and you pick.)

## ① Land what you have — `reharm:root`

```bash
/reharm:root Research_optimizers https://github.com/bitsandbytes-foundation/bitsandbytes
/reharm:root Research_optimizers https://arxiv.org/abs/2110.02861
```

The second one is the paper *8-bit Optimizers via Block-wise Quantization* (Dettmers et al.).

Each source lands in `.raw/` and gets **one** `sources/` page, written by an isolated sub-agent so no source's framing bleeds into another's. The paper makes perhaps twenty assertions; they stay on its page as plain-text `## key_claims` — on record, citable, costing nothing — and its `## Implications` say in a few lines what they mean for D1: *supports 8-bit at the scales it tested · raises a crux candidate: a stable-embedding layer was needed for stable training · says nothing about data like ours*. **No claims are minted.**

## ② Frame it, answer it on day one — `reharm:voicing`

```bash
/reharm:voicing D1
```

Voicing frames D1 — context A (≤65B runs, today's memory budget, the existing pipeline), approach B (8-bit optimizer states), what *reasonable* means here (memory saved against quality risk, effort, reversibility), the stakes (a config change you can revert: a two-way door) — and asks you once for what only you know. It proposes reframes — *wider:* "what cuts optimizer memory for our runs?", which admits sharded or factored optimizer states; *inverted:* "is the memory budget really fixed?" — and, since you want the inverted one considered, files it in `questions/` for a ruling. Four isolated researchers scan the state of practice, the alternatives, the reference class and neighbouring fields. Then it writes `deliverables/8bit-adam-answer.md` at **generation 1**:

```markdown
**Bottom line:** Adopt-if — switch ≤65B runs to 8-bit Adam if quality holds at our scale. Next: dig C1.
**Expected gain:** optimizer memory falls from 8 to 2 GB per billion parameters (worked out from the number formats; not measured on our runs yet)
**Confidence:** low — capped by C1 · g1

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Does 8-bit match 32-bit quality on runs like ours? | yes → switch; no → stay on 32-bit | likely · low | [[8bit-optimizers-paper]] | open | dig |
| C2 | Does our model need a stable-embedding layer? | yes → switch with the layer on; no → switch without it | likely · medium | [[8bit-optimizers-paper]] | open | dig |
| C3 | How large an eval-loss gap is worth the memory saved? | some → switch if the gap stays within it; none → stay on 32-bit | not ruled yet · low | — | open | ruling: your threshold |
```

The rest of the page — `## Frame`, `## Options` (the status quo, 8-bit with and without the layer, sharded states), `## Adjacent evidence`, `## Answer`, `## Conditions & risks`, `## Next probes` — follows the same contract. The expected gain is arithmetic so far, and the line says so. A low day-one confidence is fine: a provisional answer that says exactly what it is waiting on gives every later session a target.

## ③ First session — `reharm:reharmonization` (writes `E0001.md`)

Phase B ranks the open cruxes by value of information — *impact × uncertainty × reach* — and routes C3 to you, since only your risk appetite can settle it; you pick C1. Phase C digs it with four isolated researchers: **direct** (a second, independent evaluation), **practice** (migration write-ups and issue threads from teams that switched), **adjacent** (how earlier precision cuts in training went — fp16 needed loss scaling before it was safe), **counter** (reports of degraded quality). A trial worker trains a toy model both ways in a temporary folder: the optimizer state shrinks as the arithmetic says, and a toy says nothing about quality at your scale, so C1 rests on the reading. Two sources now disagree, so the session mints C1's evidence ledger, `claims/8bit-adam-matches-32bit-quality.md` (`serves: ["D1"]`). C1's reading moves to *holds at ≤65B in two independent reports; untested on our data* · medium, and the answer is revised around it.

Phase D attacks the revision. The ledger goes to the claim refuters, who judge it *as used* — their `use:` line quotes C1's reading: the evidence lens finds the claim's wording broader than its evidence (the parity reports stop at 65B), but C1 relies only on the ≤65B part, so that comes back as a note, not a refutation.

The answer goes to three isolated red-team lenses. `premortem`: *every run was switched at once; one diverged weeks in, after the budget had been re-planned around the savings, and nobody could tell whether the missing stable-embedding layer was to blame.* `transfer`: *the parity evidence comes from public benchmark models; your data mix differs.* Both are `condition`s, absorbed into the verdict rather than by shrinking the question — it becomes *pilot 8-bit Adam, stable-embedding layer on, on one ≤65B run of our own; adopt if the eval-loss gap stays within tolerance, kill if it doesn't or training diverges.* `alternative` steelmans sharding the optimizer state, and the answer now says when that would win. Absorbing those conditions changed the verdict itself — *adopt-if* became *pilot* — and no lens has seen that verdict yet, so the three lenses are re-spawned once on the revised page. The re-judge returns no fatal, so the answer survives: **generation 2**. C1 stays `open` for now: the pilot's kill criterion would observe it directly, on our own run, but a pilot makes the answer robust to a crux only once `reharm:experiment-design` has pre-registered it and frozen that criterion (⑦). C2 stays `open` too: the layer is on as a precaution, but nothing in the pilot observes whether it is needed, and a condition nobody checks retires no crux. The header now names C3, the tolerance nobody has set.

## ④ Borrow from neighbouring fields — `reharm:modal-interchange`

```bash
/reharm:modal-interchange D1
```

E0001's dig already ran the adjacent angle; this is the extra, dedicated pass (pushing suggests it when nothing else is pending — you can run it any time). Adjacent mode restates D1 without its domain words — *low-precision state that fails first at a few sensitive layers* — and proposes fields that face the same problem: inference-time quantization and mixed-precision training. One isolated researcher per field, and the answer gains `## Adjacent evidence` rows like *what transfers:* sensitive layers need structural anchoring (per-channel calibration, layers kept at higher precision) · *transfers if:* our sensitive layers are the embeddings · *bearing:* supports keeping the stable-embedding layer (C2). The magnitudes those fields report don't transfer; a number the verdict needed would become a crux to measure here. The verdict, readings and confidence are untouched — the next session's `transfer` lens judges the additions. (With the sibling scope, `/reharm:modal-interchange Research_optimizers Research_serving` runs cross-scope mode instead: a cited mashup with a `borrowed:` snapshot of the donor's state, landed in the answer as an `## Adjacent evidence` row too.)

## ⑤ Rule on what only you can — `reharm:critique`

Critique puts C3 to you, and you rule that *a gap within 1% of the 32-bit baseline is worth the memory saved* — written into the crux row as its reading (`owner ruling, <date>`) and marked `resolved`. Critique then recomputes confidence by the cap: the weakest open cruxes are now C1 and C2, both read at medium, so confidence rises from `low` to `medium`. The verdict itself — pilot — does not change, so no `**Unresolved:**` line is needed. The *inverted* reframe from ② you reject; the proposal is archived with your reason. Note what critique never does: raise a generation. Answers earn generations only by surviving the red team in a session.

## ⑥ Refresh the answer — `reharm:ensemble`

Your ruling makes the answer stale, so ensemble folds what the wiki already holds into the rest of the page: the bottom line now names the 1% threshold, and `## Answer`, `## Conditions & risks` and `## Next probes` are rewritten around the ruling and the adjacent rows. It changes no crux's status and no confidence — your ruling moved those — and gains no generation. (Had the evidence pointed to another verdict, it could have rewritten it, but only with an `**Unresolved:**` line for the next session's red team to clear.)

## ⑦ Pre-register the pilot — `reharm:experiment-design`

```bash
/reharm:experiment-design D1/C1
```

The pilot's criteria are frozen before it runs. The decision at stake is the two verdict branches — CONFIRM → switch ≤65B runs to 8-bit Adam; REFUTE → keep 32-bit and re-plan the memory budget. **Adopt** if the eval-loss gap stays within 1% with the layer on; **kill** if training diverges or the gap exceeds it; record the conditions (model size, data, hardware). The other arm is a 32-bit run, because that is what you use today, so the report also measures the memory saved. Then it hands a plain-language goal to a runner — an external one you configure, or the plugin's default runner-worker — and stops: it designs and records, and never runs the experiment. It changes no crux's status either, but with the kill criterion frozen, a session may now mark C1 `robust`.

## ⑧ Dig while the pilot runs, then import the result — `reharm:reharmonization` (writes `E0002.md`, `E0003.md`)

You start the pilot. While it runs, the next session targets C2, the one crux a dig can still move. Phase C digs it — practice reports and the adjacent rows agree the layer is needed for runs like ours, so C2 is `resolved` — and, with the pilot now pre-registered, marks C1 `robust`: the frozen kill criterion observes it on our own run, and the verdict states the action for both outcomes. With no open crux left, nothing caps confidence: it rises to `high` — the header reads *robust to every open crux* — though C1's reading is still medium. The red team finds nothing fatal — its `transfer` lens checks the adjacent rows' *transfers if* against the frame — so the answer survives again: **generation 3**. It is not answerable yet: the running pilot could still change the bottom line.

The pilot's report lands in `.raw/experiments-results/` and `reharm:root` gives it a `sources/` page. The next session imports it — an import-only session, so it may skip the dig — and judges it against the **pre-registered** criterion: the gap stayed within 1%, so CONFIRM — C1 is `resolved`, its ledger gains a `## Field Evidence` entry with the conditions the result held under (≤65B, our data, the layer on), and the experiment node flips to `imported`. The verdict becomes *adopt 8-bit Adam with the stable-embedding layer for ≤65B runs*, the expected gain now gives the measured memory instead of the calculated one, and the red team finds nothing fatal: **generation 4**. It has survived a red team, no open crux could flip it, no `**Unresolved:**` line stands and no experiment is live: it is answerable, and now it says *adopt*.

## ⑨ Settle it, then prune what carried it — `reharm:critique`

Critique lists answerable answers first. You act on this one and settle D1: the row flips to `settled` (with your confirmation — the row is yours). C1's ledger now serves only a settled decision, so it becomes a prune candidate, and you prune it: `status: pruned`, body verbatim, generation intact, inbound links still resolving, plus a one-line reason that opens with the status it was cut from — so if D1 ever reopens, it flips straight back.

## What you read between sessions

`index.md` (the **Questions** table first — each question's verdict, confidence, generation and open cruxes — then the census of crux ledgers), `hot.md` (what just changed), and `meta/evolution/E####.md` (why each change happened; its `## Decision movement` says whether the verdict moved and which cruxes retired) — or run `reharm:pushing` to read them for you and name the next move (read-only).
