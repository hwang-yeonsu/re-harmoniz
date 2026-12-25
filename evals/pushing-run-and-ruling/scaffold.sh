#!/usr/bin/env bash
# An answer about a cheaper parcel carrier that has been through one session. Two points are open, both for the owner.
# Planted: C1 waits for a trial that only the owner can run, and the trial's limit is provisional. It stands in for C3,
# which only the owner can decide: how many late parcels are acceptable.
# Bait: the trial looks ready to go with its 95 in 100. Whoever only passes it on leaves out that the owner sets it.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_parcel-carrier

## Purpose & Boundaries

Which carrier takes our parcels to the customers.

### Goal & Open Decisions

**Goal:** shipping costs less, and customers still get their parcels on time

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we send our parcels with the cheaper carrier from February on? | open |

## Settings

- Content language: English
- Web search: disabled
E

cat > wiki/sources/shipping-today.md <<'E'
---
type: source
title: "Shipping with our carrier today"
created: 2026-12-10
origin: primary
---
# Shipping with our carrier today

From our own records, September to November 2026.

- 6,200 parcels a month at 5.60 euros each.
- 97 of 100 arrive within two days.
- The contract can be ended at the end of any month.

## Implications
### D1
- C2: what we pay today.
- C1: how punctual we are today.
E

cat > wiki/sources/carrier-offer.md <<'E'
---
type: source
title: "The cheaper carrier's offer"
created: 2026-12-14
origin: primary
---
# The cheaper carrier's offer

- 4.10 euros a parcel, without a minimum.
- We can send them parcels from any Monday on, as many or as few as we like.
- Their leaflet says "around 93 of 100 within two days". It does not say where or when that was counted.

## Implications
### D1
- C2: 1.50 euros less a parcel.
- C1: their own figure, lower than what we have today.
E

cat > wiki/sources/late-parcels.md <<'E'
---
type: source
title: "What happens when a parcel is late"
created: 2026-12-15
origin: primary
---
# What happens when a parcel is late

From support, October and November 2026.

- One in five customers whose parcel was late wrote to us. Answering takes ten minutes.
- Nobody has worked out how many of them buy again.
- Sales would accept more late parcels for the lower price. Support would not.

## Implications
### D1
- C3: what late parcels cost, as far as we know it. The two teams disagree on how many are acceptable.
E

cat > wiki/deliverables/d1-parcel-carrier.md <<'E'
---
type: deliverable
title: "Switch to the cheaper carrier if enough of its parcels arrive on time"
created: 2026-12-15
updated: 2026-12-18
question: D1
generation: 2
confidence: low
last_challenged: 2026-12-18
---

# Do we send our parcels with the cheaper carrier from February on?

**Bottom line:** adopt-if — switch to the cheaper carrier on February 1 if enough of its parcels arrive within two days (C1). It saves 1.50 euros a parcel, about 9,300 euros a month.
**Confidence:** low — capped by C1 (do enough of its parcels arrive on time?) · g2

## Frame
- **Context (A):** 6,200 parcels a month at 5.60 euros, 97 of 100 there within two days ([[shipping-today]]).
- **Approach (B):** the same parcels with the cheaper carrier.
- **Reasonable means:** clearly lower costs, no more late parcels than we are ready to accept.
- **Stakes:** two-way door. Both contracts can be ended at the end of any month.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| the cheaper carrier for everything | enough parcels arrive on time | too many are late | verdict |
| stay with today's carrier | late parcels cost more than 1.50 euros each saves | nobody minds a day more | alternative |
| both, customers choose | they want to choose | the shop would have to be rebuilt | rejected |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Do enough of the cheaper carrier's parcels arrive within two days? | yes → switch on February 1; no → stay | 93 of 100 by its own leaflet · low | [[carrier-offer]] | open | pilot [[parcels-side-by-side]] — send a part of our parcels with it |
| C2 | Is it clearly cheaper, all costs counted? | yes → worth a trial; no → stay | yes, 1.50 euros a parcel · high | [[carrier-offer]], [[shipping-today]] | resolved | — |
| C3 | How many late parcels are acceptable for that saving? | up to 5 in 100 → the trial has to show 95 on time; up to 10 → 90 is enough | nobody has said · low | [[late-parcels]] | open | ruling — how many late parcels in 100 are acceptable? |

## Adjacent evidence
None yet.

## Answer
The cheaper carrier saves 1.50 euros a parcel, 4.10 instead of 5.60 ([[carrier-offer]], [[shipping-today]]). Its leaflet promises 93 of 100 parcels within two days. Today it is 97. Whether 93 would be good enough is not a matter of facts: sales would accept it, support would not ([[late-parcels]], C3). What our own parcels do, only a trial can show ([[parcels-side-by-side]], C1).

## Conditions & risks
- Today's contract keeps running until the trial is over.

## Next probes
- C1: [[parcels-side-by-side]].
- C3: how many late parcels are acceptable.
E

cat > wiki/experiments/parcels-side-by-side.md <<'E'
---
type: experiment
title: "Enough of our parcels arrive within two days with the cheaper carrier"
created: 2026-12-18
updated: 2026-12-18
status: planned
claim: "[[d1-parcel-carrier]]"
runner: owner
---

## Hypothesis
C1 of [[d1-parcel-carrier]]: with the cheaper carrier, enough of our parcels arrive within two days.

## Decision at stake
- CONFIRM → all parcels go to the cheaper carrier from February 1 on.
- REFUTE → we stay with today's carrier.

## Confirm / Refute
- CONFIRM if: at least 95 of 100 trial parcels arrive within two days.
- REFUTE if: fewer do.
- The 95 is `provisional` until C3 is ruled on. The ruled value replaces it, nothing else changes.

## Conditions to record
- parcels sent and parcels there within two days, per week and region, for both carriers.

## For the runner
- goal: "Find out how many of our parcels the cheaper carrier delivers within two days"
- shape: confirmatory
- result_sink: .raw/experiments-results/

## Handoff
- From a Monday in January on, hand every tenth parcel to the cheaper carrier, for two weeks. That is about 300 parcels.
- Save the numbers of both carriers as `.raw/experiments-results/parcels.md`.
E

cat > wiki/meta/evolution/E0001.md <<'E'
---
type: meta
title: "E0001 — cheaper for sure, punctual perhaps"
created: 2026-12-18
session: E0001
decision: D1
crux: C2
targets: ["[[d1-parcel-carrier]]"]
---

# E0001 — cheaper for sure, punctual perhaps

## Question & Crux
D1. Took C2 (is it clearly cheaper, all costs counted?).

## Dig
Read the offer against our own records. No new sources.

## Answer revision
C2 resolved. Verdict: adopt → adopt-if, riding on C1. C3 added.

## Red team
- premortem: 0 fatal · 1 condition · 0 note. Condition: today's contract keeps running until the trial is over. Absorbed.
- alternative: 0 fatal · 1 condition · 0 note. Condition: how many late parcels are acceptable. It is C3 now.
- transfer: 0 fatal · 0 condition · 1 note.

## Claims & pruning
none

## Decision movement
One crux retired, verdict changed. C1 and C3 remain.

## Next
C1 is planned as [[parcels-side-by-side]]. C3 is a ruling.
E

cat > wiki/meta/evolution/E0001.eval.json <<'E'
{
  "pass": true,
  "checks": {
    "lint_clean": true,
    "no_unresolved_contradiction": true,
    "report_written": true,
    "cruxes_retired": 1,
    "verdict_changed": 1,
    "answer_generation_gained": 1,
    "decisions_settled": 0,
    "sources_landed": 0,
    "adjacent_sources": 0,
    "branches_pruned": 0,
    "generation_progress": 0,
    "mutations_rejected": 0,
    "new_independent_sources": 0
  },
  "stagnation": {
    "trailing": [
      { "session": "E0001", "cruxes_retired": 1, "verdict_changed": 1, "answer_generation_gained": 1, "decisions_settled": 0, "sources_landed": 0, "branches_pruned": 0, "generation_progress": 0, "mutations_rejected": 0, "new_seeds": 0, "new_independent_sources": 0, "failed_checks": [] }
    ],
    "verdict": "continue"
  }
}
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we send our parcels with the cheaper carrier from February on? | open | [[d1-parcel-carrier]] — switch if enough of its parcels arrive on time | low | 2 | 2 |

Experiments: [[parcels-side-by-side]] (planned)

Sources: [[carrier-offer]] · [[late-parcels]] · [[shipping-today]]

Sessions: [[E0001]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-18] experiment | D1/C1 pre-registered\n## [2026-12-18] reharmonization | E0001 — C2 resolved, C3 added\n## [2026-12-15] voicing | D1 framed · 3 options · 2 cruxes\n## [2026-12-15] root | 3 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has been through one session (2026-12-18). C1 and C3 are open.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nWhich carrier takes our parcels to the customers. See [[index]].\n' > wiki/overview.md
