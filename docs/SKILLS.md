# re:Harmoniz skills — which one, and when

**English** · [한국어](SKILLS.ko.md)

Eight skills plus one setup wizard, each one command. You don't have to memorize them: when you're not sure what to do next, run [`reharm:pushing`](#reharmpushing--ask-what-now) and it reads the scope and names the move. This guide is for when you'd rather choose yourself — it maps *situations* to skills, and says what each one will and won't touch.

Every skill also fires on plain language (English or Korean), so you can say what you want instead of typing the command. The trigger phrases are listed with each skill.

## Quick chooser

| If you want to… | Run |
|---|---|
| Start a topic, or bring in a paper / repo / note / experiment report | [`reharm:root`](#reharmroot--bring-new-material-in) |
| Turn a topic into the questions worth answering | [`reharm:voicing`](#reharmvoicing--explore-directions-write-the-day-one-answer) — topic mode |
| Frame a question and get a first answer you could act on today | [`reharm:voicing`](#reharmvoicing--explore-directions-write-the-day-one-answer) — question mode |
| Know where things stand and what to do next | [`reharm:pushing`](#reharmpushing--ask-what-now) |
| Make an answer better by digging the crux that matters most | [`reharm:reharmonization`](#reharmreharmonization--make-one-answer-better) |
| Settle a question, rule on a crux that turns on your values, or accept a reframe | [`reharm:critique`](#reharmcritique--the-calls-only-you-can-make) |
| Cut claims nothing rests on any more | [`reharm:critique`](#reharmcritique--the-calls-only-you-can-make) — it owns pruning too |
| See what neighbouring fields already know about a question | [`reharm:modal-interchange`](#reharmmodal-interchange--borrow-from-neighbouring-fields-and-scopes) — adjacent mode |
| Link two research scopes | [`reharm:modal-interchange`](#reharmmodal-interchange--borrow-from-neighbouring-fields-and-scopes) — cross-scope mode |
| Retire a crux only a pilot or a measurement can settle | [`reharm:experiment-design`](#reharmexperiment-design--design-a-pilot-or-experiment) |
| Bring an answer up to date with what the wiki already holds | [`reharm:ensemble`](#reharmensemble--refresh-the-answer) |
| Run the loop unattended — set up and start in one command | [`reharm:loop-setup`](#reharmloop-setup--set-up-and-start-the-autonomous-loop) |

**Before any of them: say what the scope is for.** The scope's `CLAUDE.md` carries a `### Goal & Open Decisions` block — one row per practical question the scope exists to answer, written the way it will be acted on: *"under A, do we adopt B for G?"* or *"how do we wire X into Y?"*. Each row is settled by something you *do* outside the wiki, not by something you'd like to know. Every skill below reads it: each open row gets one living answer, and the block decides which answer a session improves, what a new source's implications are written against, how many refuters a claim earns, and what gets cut. `reharm:root` asks for the rows when it scaffolds a scope; if you don't know them yet, `reharm:voicing` in topic mode proposes candidates and you pick. Without the block nothing breaks — but nothing steers either: the relevance rules stay switched off, and no session has an answer to aim at.

**What the skills work on: the living answer.** Each open question gets one page in `wiki/deliverables/`. It opens with a **bottom line** — the verdict, the condition it rides on, the next action, in three lines at most — and a **confidence**, then lays out the Frame, the Options, the **Cruxes**, the Adjacent evidence, the reasoning, the Conditions & risks and the Next probes. A crux (`C1`, `C2`, …) is one of the few uncertainties that would flip the verdict; each is `open`, `resolved`, `robust` or `moot`, and research is spent on the open ones. Confidence means **recommendation strength**, capped by the weakest open crux that could still flip the verdict. An `**Unresolved:**` line in Conditions & risks marks what no red team has cleared yet — a fatal objection still standing, or a verdict changed outside a session. The answer is written on day one, provisional and honest about it, and every session after that makes it better.

---

## The skills, one by one

### `reharm:root` — bring new material in

**Reach for it when:** you're starting a fresh topic, or you have something new to feed an existing one — a repo URL, a paper or article, pseudocode, an old note, a report from your own experiment runs.

**What happens:** if the scope is new — or its decision block is missing or still the template's placeholder — it first asks which practical questions the scope should answer (*"under <context>, do we <adopt approach> for <goal>?"* or *"how do we <wire X into Y>?"*) and writes the rows you give, never leaving the placeholder row behind (it would read as an open D1); if you don't know yet, it says so and points you to `reharm:voicing`'s topic mode, ingesting against the scope's purpose meanwhile. Then each piece of material is saved untouched under `.raw/` and gets **one** `sources/` page under the same stem: a short summary, the context the evidence was observed in (scale, setting, period — the red team's `transfer` lens checks against this line), what the source asserts in plain text, and **`## Implications`** — per open question, which option it supports or undermines, which crux it informs, any new crux, option or reframe it suggests, and for evidence from another context, what transfers and under which conditions. Each source is read in its own isolated sub-agent — always, even when there is only one — so one source's framing can't bleed into another's reading. The report tells you what the material means for each question: the cruxes it informs, the new crux candidates and options it raises, any reframe it hints at.

**What it won't do:** it mints no claims and never edits an answer. A source stays whole, with what it means for each question written beside it — splitting sources into propositions is what made v1 sessions grade propositions instead of answering the question. The implications wait on their source pages (the index marks the answer stale) until the next session or `reharm:ensemble` folds them in, where the red team can judge them. It fetches nothing beyond the one URL it was handed — breadth is voicing's scan, depth is a session's dig — and it lands at most 8 sources per run, listing the rest for a second run rather than silently dropping them. A bare topic with nothing concrete to land isn't ingestion at all: it sends you to `reharm:voicing`.

**Then what:** `reharm:voicing` if a question has no answer yet; otherwise `reharm:reharmonization` (the next session absorbs the implications) or `reharm:ensemble` (fold them into the answer now, without new research).

**Just say:** *"reharm root"*, *"seed the scope"*, *"add this source"*, *"시드 투입"* — or paste a URL.

### `reharm:voicing` — explore directions, write the day-one answer

**Reach for it when:** you have a topic but don't yet know which questions are worth answering (**topic mode** — also what runs when no decision is open), or a question has no answer yet — or its answer has stopped moving (**question mode**). Every answer starts here.

**What happens:** in **question mode** it first frames the question: context A (what is fixed and what is actually a choice), approach B (exactly what is being evaluated), what *reasonable* means here (payoff, cost and effort, risk, time to value, reversibility, fit, upkeep), and the stakes (a one-way or a two-way door). It fills what the scope already says and asks you once for what only you know. Then a **reframe check**: two or three alternative framings — *wider* (the goal behind the question), *narrower* (which part of B, under which part of A), *inverted* (is A really fixed?) — each with a line on what it would change. Then a **landscape scan**: up to four isolated researchers in parallel, one per direction — the state of practice for B, the alternatives to B, the reference class (B-like efforts in contexts like A, and how they went), and neighbouring fields that face the same structural problem. From what they land it builds the **options** (status quo included), the **adjacent evidence** (each row saying what transfers and under which conditions), and **3–6 cruxes** ranked by value of information, each with its current reading and its cheapest next probe — a dig, a pilot, or your ruling. Last, the **day-one answer** in `deliverables/`: a bottom line of three lines at most (verdict · the condition it rides on · the next action), a confidence capped by the weakest open crux — usually `low` on day one, and that's fine — and the full body. For adopt-type questions the verdict uses practical words: *adopt · adopt-if · pilot · defer · reject*. Run on a pre-2.0 answer, it converts the page to the new body, keeping every citation.

In **topic mode** it runs the same scan over the topic itself — the landscape, the open problems and disputes, where practitioners are stuck, neighbouring fields — and returns 3–7 **candidate questions**, each phrased as a decision, with the context it presumes and a line on why acting on its answer would matter. You pick; only the rows you picked are written into the decision block, and it offers question mode on each.

(The name is a music term — the same chord can be voiced many ways, and choosing the voicing is half the arrangement.)

**What it won't do:** it decides nothing on your behalf. No decision row is written unless you picked it, and nothing is settled, split or superseded here — reframes are listed for you, and the ones you want considered are filed as `questions/reframe-<ID>-<slug>.md` pages for a ruling in `reharm:critique`, never applied. It mints no claims: evidence lives on `sources/` pages, cruxes in the answer's table. And it doesn't red-team its own answer — the day-one answer is provisional by design, and voicing never raises a generation (a new answer starts at 1; a re-mapped one keeps its own). A re-map never retires a crux or raises confidence either, and if it changes the verdict it adds an `**Unresolved:**` line for the next session's red team. The first `reharm:reharmonization` session digs a crux and red-teams the revision. If the crux list runs long, the frame is too wide, and it tells you so.

**Then what:** `reharm:reharmonization` to dig the top crux. And come back whenever an answer stalls: when three sessions retire no crux and move no verdict, re-voicing — a new frame, wider options, other fields — is the fix, not another dig on the same crux, even when another stagnation signal fires at the same time.

**Just say:** *"explore directions"*, *"frame the question"*, *"what should we research"*, *"방향성 탐색"*, *"질문 설계"*.

### `reharm:pushing` — ask "what now?"

**Reach for it when:** you've come back to a scope after a while, or you simply don't know what the highest-value next move is. **This is the one to run when in doubt.**

**What happens:** it reads the whole state — the declared questions and each one's living answer (verdict, confidence and the crux capping it, generation, open cruxes and what each one needs next), whether an answer is stale or already answerable, material not yet landed, the last session's stagnation verdict, live experiments, stuck cruxes, the prune and re-binding queues — and names one next move with the evidence that triggered it: map the questions or frame one (voicing) / land material (root) / settle, rule or prune (critique) / design a pilot or experiment / escalate stuck evidence to deep research / refresh a stale answer (ensemble) / dig the top crux a dig can move, or run a red-team-only session (reharmonization) / bring in neighbouring fields or a sibling scope (modal-interchange).

The order rests on two principles. **No research before there is an answer to aim it at** — so mapping the questions and framing an answer sit above everything that spends research effort. And **realizing value you already earned, or lowering the cost of every later session, comes before adding work** — so "this question is answerable now, settle it" and "these branches are dead" both rank above "dig the next crux", as do both stagnation verdicts, which exist to stop the loop repeating itself. In between, the top open crux is routed by the probe that can actually move it — to a design when only a measurement or pilot can, to you when only your values can, to a deeper external pass when it is stuck — instead of letting momentum dig a crux no dig can retire. A crux already waiting on its pre-registered run drops out of that ranking, and no move is recommended twice on the same trigger. The dedicated fusion pass (modal-interchange) comes after digging on purpose: every dig already runs the `adjacent` angle, so the extra pass is for idle time.

**What it won't do:** it changes nothing and runs nothing. It only points. And it won't pretend to prioritize a scope that hasn't said what it is for — with no open question, its answer is voicing's topic mode (or, if you already know the questions, what to write).

**Then what:** run whatever it recommends.

**Just say:** *"what next"*, *"where do I stand"*, *"다음 뭐 해"*, *"상태 봐줘"*.

### `reharm:reharmonization` — make one answer better

**Reach for it when:** a question has a living answer with open cruxes and you want it to move — new material or new doubt has landed on it, or its top crux is ripe to dig — or the answer is waiting for a red team: it carries an `**Unresolved:**` line, or it has never survived one and nothing is left to dig. This is the core loop — the skill the project is named after.

**What happens:** one full cycle on **one question and one crux** — **Retrospect** (read every source naming the question that the answer does not link yet; anything that contradicts a stated condition or crux reading becomes the first candidate) → **Target** (the question, then its open cruxes ranked by value of information — does it flip the verdict, how weak is the reading, can a dig move it this session; you choose) → **Dig & revise** (four isolated researchers, one per angle — `direct`, `practice`, `adjacent`, `counter`; a two-way-door question may skip `counter`, never `adjacent`, and a session that only imports a landed field result may skip the dig — then the answer is revised: the crux's reading and status, new options and cruxes, adjacent evidence with its transfer conditions, the bottom line, the verdict and its conditions, the confidence) + prune sweep (report the claims nothing rests on) → **Red team** (three isolated lenses attack the revised answer, each reading the bottom line and the Frame against the decision row as written: `premortem` — it was acted on and failed, why?; `alternative` — steelman the option it didn't pick; `transfer` — was the evidence observed in a context like yours?) → **Record** (`E####.md` + `index`/`hot` refresh). Each objection is graded by what it does to the action: a `condition` is written into the answer as a condition, a staged step, a kill criterion or a new crux; a `note` is one line; a `fatal` is answered by changing the verdict or rebutting it from the cited evidence — and either way goes back to one re-judge by the re-spawned isolated lenses, because a fatal is never cleared in-context. A `condition` absorbed by changing the verdict itself takes that same re-judge, since no lens has seen the new verdict, and absorbing keeps the bottom line to three lines. The answer gains a generation only when the lenses return no `fatal`, on the first round or on that re-judge, and a passing red team removes every `**Unresolved:**` line. With `Web search: disabled` no researcher is spawned: the angles re-read what the scope already holds. When nothing is left to dig but the answer is still at generation 1 or carries an `**Unresolved:**` line, the session is **red-team-only**: it skips the dig, folds in whatever the answer has not absorbed yet, and goes straight to the red team.

**What it won't do:** it **never shrinks the question to escape an objection** — objections become conditions, cruxes or verdict changes; reframing the question is your ruling, in `reharm:critique`. It won't pick the crux for you — you choose from the ranked list. It won't run without something to aim at: no answer, or no crux table, sends you to `reharm:voicing` first. It won't dig a crux no dig can retire: one only a measurement or pilot can settle goes to `reharm:experiment-design`, one only your values or risk appetite can settle goes to `reharm:critique`, and one stuck on the literature for two sessions can escalate to deep research if the scope enables it. And it won't grind: there is only that **one** re-judge; a fatal objection still standing after it downgrades the verdict to what it leaves standing, is written into `## Conditions & risks` as an `**Unresolved:**` line, keeps the generation, and opens or re-ranks the crux it points at. Pruning, settling and reframes are proposed, never applied — you pick.

**One thing worth knowing:** confidence is **recommendation strength**, not certainty. It may not exceed the weakest open crux that could still flip the verdict, and the header names that crux. A crux stops capping it when it is resolved — or `robust`: the action recommended in your context is the same whichever way the crux resolves, because the verdict stages a pilot whose kill criterion observes the crux there, hedges, or runs a check there before acting, with the action stated for each outcome. A pilot counts only once `reharm:experiment-design` has pre-registered it, freezing its kill criterion; until then the crux stays open and keeps capping confidence. A condition nobody will check keeps the crux open too. That is why *"pilot B for two weeks; adopt if the gap stays under tolerance"*, once pre-registered, can be `high` while the crux beneath it is still `low`. Carving the uncertain region out of the verdict (*"adopt B where scale ≤ X"* when your scale is the unknown) is narrowing, not robustness, and the red team treats it as `fatal`. Only a session's red-teamed revision or your ruling in `critique` moves a crux to `resolved`, `robust` or `moot`. Evidence certainty stays visible, crux by crux.

**And claims?** They survive as **crux evidence ledgers**, minted only when a crux needs a page of its own — conflicting sources to adjudicate, an experiment result to import, a reading several questions lean on. They still climb the maturity ladder (`seed → developing → hardened → evergreen`) on their own evidence currency (EVOLUTION.md §3), and they still face isolated refuters — but only when a reading the verdict leans on rests on one contested claim, at a depth set by what rests on it, and each refuter is told how the answer uses the claim: a flaw that wouldn't change that use is a note, not a refutation. A claim's generation still means it survived the full three-lens pass; a single-lens pass buys currency, never a generation.

**Then what:** `reharm:critique` if the answer is now answerable or the session left residue only you can rule on; `reharm:pushing` to pick the next move.

**Just say:** *"evolve the answer"*, *"dig the crux"*, *"run evolution"*, *"진화 돌려"*.

### `reharm:critique` — the calls only you can make

**Reach for it when:** something is waiting on a ruling only you can give — an answer has become **answerable** (it has survived a red team, no open crux could flip the verdict, no `**Unresolved:**` line stands, no live experiment would change it), a crux turns on your values, priorities or risk appetite rather than on facts, voicing or a session filed a reframe proposal (a `questions/reframe-<ID>-…` page), an `**Unresolved:**` line is waiting for your call, or the autonomous loop left you owner notices (`settle-`, `ruling-`, `run-`, `escalate-`, `fold-` or `needs-binding` pages in `questions/`). **Or** when the backlog has piled up — open questions, contradictions sitting on two nodes, stalled claims, lint warnings — or claims have accumulated that nothing rests on any more. None of these is settled by another round of research.

**What happens:** it gathers the board and interviews you. **Answer-level items come first, one at a time**, each with 2–4 concrete options (*settle now · settle after the pilot · keep open*), because each one changes what you will do:

- **settle** — you act on the answer; the decision row flips to `settled` (with your confirmation — the row is yours), and the crux ledgers that served it become prune candidates.
- **rule on a crux** — your ruling becomes its reading, dated, with your rationale as its evidence; the crux is `resolved` (or `robust`, if the ruling makes the action the same either way), and critique recomputes the answer's confidence itself. If the ruling changes the verdict, it adds an `**Unresolved:**` line for the next session's red team.
- **reframe** — adopting one supersedes (or splits) the decision, and voicing takes on the successor; rejecting one archives the proposal, though an option it carried may stay in the answer.
- **an `**Unresolved:**` line** — accept it (it becomes a stated condition), overrule it with a stated reason (it is removed, the reason recorded), or leave it for the next session, whose red team clears it if it passes.

Then the rest, batched: themed items in a single multi-select triage (promote / merge / sharpen into a crux / archive / hold), questions untouched for 4+ sessions (never the loop's owner notices) proposed as one aging batch, and the prune queue in one batch grouped by reason — *unassigned*, *all its decisions are settled*, *superseded by a design decision*, *no open crux rests on it*. Your rulings are applied: contradictions absorbed into `## Objections & Limits`, duplicates folded into their parent (the absorbed node keeps a pointer, never deleted), dead branches flipped to `pruned`, and anything that needs research becomes an `open` crux row in the answer it bears on. Each loop owner notice is worked through the matching ruling and then closed (`status: answered`).

**Two things about pruning specifically.** It is **not a judgement on the claim** — a node at `hardened · g5` can be pruned, because the only question is whether anything open still rests on it, and the body, objections and generation are all left exactly as they were. And a node on the queue is often a **binding gap rather than a dead branch**, so the fix is offered right next to *prune*: *bind to a decision* for an unassigned node, *link to a crux* for a claim that does carry an open crux's reading. Every prune records the status it cut from (`Pruned from hardened: …`), which is what lets a reopened decision put its branches back.

**When the question itself was wrong,** this is also where you say so — usually on a reframe voicing proposed. A decision that stopped being the right question — too broad, badly framed, made moot — is marked `superseded`, not `settled`: it was never answered, and recording it as answered would leave a false record. Its row stays in the table with a pointer to whatever replaced it (`→ D4, D5`), and the nodes that served it are **re-bound to the successor** rather than cut. Splitting an over-broad decision in two is this same path. The one rule that matters: never delete a row to reuse its ID, or every `serves:` pointing at it silently re-aims at the new decision.

**What it won't do:** it never raises a generation — an answer earns one only by surviving the red team in a session, a claim only by surviving full-depth refutation — so it adjusts readings, `confidence` and `status` only. A ruling never shrinks the question: if the question should change, that is a reframe, recorded as `superseded` with a successor, not a quiet rewrite of the row or the answer. It never auto-archives or auto-prunes: both are always *proposed*, never silent. And it never edits a claim while pruning it. The owner-only verdicts — settling, ruling on a crux, adopting a reframe, clearing an `**Unresolved:**` line — need your explicit answer: under a loop's delegated authority it lists them for you and takes none.

**Then what:** `reharm:voicing` for a successor question; `reharm:reharmonization` to dig what is still open — its red team also clears any `**Unresolved:**` line a ruling left.

**Just say:** *"settle the decision"*, *"rule on this"*, *"critique the wiki"*, *"adjudicate"*, *"결정 확정"*, *"모호한 것 정리"*.

### `reharm:modal-interchange` — borrow from neighbouring fields and scopes

**Reach for it when:** you suspect the question has already been answered somewhere nearby — in a field that faces the same structural problem — or an answer's `## Adjacent evidence` is still empty. Or you have two research scopes and one side's open crux might be answered by the other's evidence. Every dig already runs an `adjacent` angle — the main way neighbouring fields come in — so this dedicated pass is for idle time, which is when pushing suggests it.

**What happens:** the mode follows what you give it. **Adjacent mode** (a question ID, a field or topic name, or nothing when there is one open question): it restates the question without its domain words — the mechanism or tension it turns on (*"a gate that must block on failure"*) — picks two or three neighbouring fields that face the same problem (yours first; otherwise it proposes them and you adjust), researches each with an isolated researcher, and **appends** to the answer: `## Adjacent evidence` rows (field · what transfers · transfers if · bearing), new options, and new cruxes as `open`. **Cross-scope mode** (a second scope path): light recon of both scopes surfaces the crossover and mints a `mashups/` insight in the *current* scope whose `sources:` wikilink both originating nodes, then lands it in your answer as an `## Adjacent evidence` row, linked from the crux it informs. (The name is a music term — borrowing a chord from a parallel mode.)

**What it won't do:** it never touches the verdict, a crux reading or the confidence — the next session folds the additions in, and its `transfer` lens judges them. Every borrowed row must say *what transfers* and *transfers if*: what crosses fields is the **form** — a mechanism, a structure, a failure mode, a procedure — never the magnitude, so a number the verdict would need from another field becomes a crux to measure in your own context, not a borrowed figure. In cross-scope mode it never copies or edits the other scope's node — it *cites* it, and stamps a `borrowed:` snapshot so later donor drift surfaces as an objection instead of silent rot. The mashup is born `seed`, its confidence no higher than its weakest premise (borrowed ones included), and a crossover that serves none of this scope's open questions becomes a `questions/` entry instead. If no genuine crossover exists, it says so and stops rather than forcing one.

**Then what:** `reharm:reharmonization` — the next session folds the additions into the answer and red-teams them.

**Just say:** *"what do other fields do"*, *"adjacent fields"*, *"modal interchange"*, *"cross-scope mashup"*, *"인접 분야"*, *"크로스 매쉬업"* — with the field names or the second scope.

### `reharm:experiment-design` — design a pilot or experiment

**Reach for it when:** an answer's crux is one **no amount of reading can retire** — how B behaves on *your* data, at *your* scale, with *your* people — so only a measurement or a pilot can settle it. Often the answer's best verdict already says as much: *"pilot B; adopt if X"* — and that pilot makes the crux `robust` only once it is pre-registered here, its kill criterion frozen. A claim stuck one step from the top — surviving refutation but blocked at the `hardened → evergreen` gate for want of field evidence — needs the same real-world result and qualifies too.

**What happens:** first the **decision gate** — what *action* does the result change? For a crux this is usually met by construction, since a crux exists because it flips the verdict: the two branches are the verdict branches (CONFIRM → adopt B; REFUTE → keep the status quo). It still checks, because a crux can lose its bite after it was written, and each branch must name something that differs *outside the wiki*. Then the **testability gate**: a definitional, analytical or historical target has no runnable result and goes back to a dig, its `Next probe` rewritten to say so. Then it pre-registers the run: a hypothesis, that `## Decision at stake` pair, a **CONFIRM/REFUTE criterion fixed before the run** — for a pilot, the **adopt** and **kill** criteria — so the result can't be rationalized after the fact, the conditions to record, and a plain-language goal handed to a runner — your external runner if the scope names one, else the plugin's default **runner-worker**, recorded on the node so you (or the autonomous loop) can launch it later. The node is linked from the crux row's `Next probe` cell — one live experiment per crux.

**What it won't do:** it never runs code — it designs and records only; the actual run happens elsewhere, and its result comes back as a new source. It **won't pre-register a decision-free experiment**: if CONFIRM and REFUTE lead to the same action, or the only thing that moves is a maturity label ("the evergreen gate opens"), it stops, rewrites the crux's `Next probe` to what it actually needs (a dig, or a `moot` proposal) so pushing stops routing it back here, and sends you to `reharm:reharmonization` — a crux that fails this gate usually should be marked `moot`, not measured. And it never edits a verdict or raises a generation: the crux reading moves when the result is imported.

**Then what:** launch the run per the `## Handoff` block (spawn the default runner-worker, or invoke your external runner) → `reharm:root` the result → the next `reharm:reharmonization` imports it into the crux, judged against the pre-registered criterion (for a claim, under `## Field Evidence` — which is what opens the `evergreen` gate).

**Just say:** *"design a pilot"*, *"design an experiment"*, *"pre-register experiment"*, *"파일럿 설계"*, *"실험 설계"*.

### `reharm:ensemble` — refresh the answer

**Reach for it when:** you need the current best answer written down without running a research session — the answer has not absorbed something bearing on it: a source whose implications name the question that the answer does not link yet (field results and design decisions arrive this way too), or a crux you ruled since its last revision (the answer is **stale**; a session on another question doesn't count). Run it before settling a question, too, so the answer you act on is the current one.

**What happens:** it collects everything the wiki **already holds** for the question — the implications of every source naming the question that the answer does not link yet, the crux ledgers its rows cite (with each one's `(status · confidence · generation)` snapshot), live experiments on its cruxes, your rulings and design decisions since — and folds it into the living answer in place. Crux readings and evidence are updated and new candidates join as `open` rows, new options and adjacent evidence are added, and the reasoning, conditions, next probes and bottom line are rewritten, every load-bearing sentence citing its evidence inline and every other source it read on the `Also read:` line — which is what clears the staleness. Confidence can only stay or drop, naming the crux that caps it. If the evidence now points to a different verdict, it may rewrite the verdict — and adds an `**Unresolved:**` line, so the answer can't count as answerable until a session's red team has seen it.

**What it won't do:** no new research — no web search, no researchers; the gaps it exposes become crux rows or next probes. No generation — only surviving the red team in a session raises one, so `generation` and `last_challenged` stay where they are. It never changes a crux's status and never raises confidence: `resolved`, `robust` and `moot` are moved only by a session or your ruling, so a crux that now looks settled or dead is flagged in its row and in the report for the next session to judge — rows are never deleted — and making a crux robust is a session's move, not a refresh's. It writes only the answer page and the close-out files (`index`/`hot`/`log`) and never moves any claim's state; it updates in place, never a `-v2` file (git owns versions). With no answer yet, it stops and recommends voicing — a day-one answer needs a frame, options and cruxes, which is exploration, not synthesis. And settling the decision isn't its call: when the answer looks answerable it says so, and you settle it in `reharm:critique`.

**Then what:** `reharm:reharmonization` on the top crux, or `reharm:critique` to settle the decision if the answer is now answerable.

**Just say:** *"refresh the answer"*, *"synthesize the answer"*, *"write the answer now"*, *"답변 갱신"*, *"답변 합성"*.

### `reharm:loop-setup` — set up and start the autonomous loop

**Reach for it when:** you want the skills above to run *unattended* (overnight batches, long-horizon accumulation) and don't want to hand-edit the loop template.

**What happens:** it detects the scope, checks that it declares at least one open decision, interviews you for the real choices (`MAX_ITERS`, `RUN_EXPERIMENTS`, sibling scope, dynamic vs interval pacing), derives the mechanical fields itself, validates the experiment gate *before* the first tick, writes `.claude/loop.md`, and starts the native `/loop` — all in one invocation. Each tick of that loop does one thing: one skill run, and for a session, exactly one crux.

**What it won't do:** it decides nothing about knowledge. The unattended auto-decisions live in the loop template it writes (see the [autonomous-loop guide](../templates/loop.guide.md)), and they activate only after you answer the interview and the loop starts. It **refuses to start on a scope with no open decision** (nothing declared, or every row settled or superseded) — and points you to voicing's topic mode for candidates — because a loop with nothing to steer by will spend real tokens on whatever it happens to find, and unlike you, it won't notice. Your calls stay yours once it runs, too: the loop may draft a day-one answer, but owner-only work — settling, values cruxes, manual runs, escalations, reframes, the claims it may not prune — is filed once for you under a fixed name and passed over — those notices are `reharm:critique`'s agenda, closed once you act on them. It steers only by open decisions that still have work it may do, and when none is left it stops (`awaiting-owner`) instead of polishing.

**Then what:** keep the session open and the machine awake; to stop it early, tell the loop to stop and it ends itself explicitly; re-run the wizard after a plugin upgrade to pick up template fixes (it keeps your CONFIG values).

**Just say:** *"reharm loop setup"*, *"start the evolution loop"*, *"자율 루프 설정"*, *"루프 시작"*.

---

## A natural order (but it's not linear)

A scope usually flows like this:

```
root ───────▶ voicing ──────────▶ reharmonization ──────▶ critique
(scaffold,    (the questions,     (dig one crux,          (settle, rule on
 land          frame, day-one      revise, red-team        cruxes and
 material)     answer)             the answer)             reframes, prune)
                                  │
                                  ├──▶ ensemble           (refresh, no new research)
                                  ├──▶ experiment-design  (a crux only a pilot can retire)
                                  └──▶ modal-interchange  (neighbouring fields, a sibling scope)
```

But you rarely walk it front to back. New material re-enters at `root` at any time, and its implications wait on their source pages until the next session — or `ensemble` — folds them in. `reharmonization` is the step you repeat, one crux a session, with `ensemble` keeping the answer current in between. A crux no dig can retire leaves that loop: a measurement or pilot goes to `experiment-design`, a values call to `critique`. `voicing` comes back whenever an answer stops moving — three sessions with no crux retired and no verdict moved means re-explore, not dig again. `critique` fires whenever an answer becomes answerable, a reframe is waiting, or dead branches build up; settling a question makes the ledgers that served it prunable. When you're unsure which step you're on, `reharm:pushing` reads the state and tells you — that's the whole point of it.

## Four guarantees worth remembering

- **Generations are earned, never granted.** An answer gains one only by surviving the red team in a `reharm:reharmonization` session; a claim only by surviving the **full three-lens** refuter pass. `voicing` starts an answer at generation 1 and never raises it; `ensemble`, `modal-interchange`, `critique` and `pushing` never raise one either, and neither does the cheap single-lens tier.
- **The question is never shrunk to fit the answer.** Objections become conditions, cruxes or verdict changes. If the question really should change, that is a reframe — proposed by `voicing`, ruled on by you in `critique`, and recorded as `superseded` with a successor.
- **`pruned` is not `deprecated`.** `deprecated` says the claim failed under refutation. `pruned` says nothing depends on it any more — the claim may be perfectly sound. Keeping them apart is what lets you read a scope's history and tell "we were wrong" from "we stopped needing this."
- **Nothing is destroyed.** Collapsed claims are `deprecated` and pruned ones are `pruned` — never deleted, and pruning is reversible if the decision reopens, because each cut records the status it came from. Decisions work the same way: one that stopped being the right question is `superseded`, its row left in place, never deleted or renumbered. Crux rows are never deleted either — a dead one becomes `moot` — and crux IDs are never reused. An answer is revised in place, with git holding every earlier version. The donor in a mashup is cited, not copied; refreshing an answer never touches the claims it cites. You can always trace back.

## See also

- [`README.md`](../README.md) — what re:Harmoniz is and why.
- [`EVOLUTION.md`](../EVOLUTION.md) — the full protocol, one file.
- [`templates/loop.guide.md`](../templates/loop.guide.md) — the opt-in autonomous loop that drives these skills unattended.
