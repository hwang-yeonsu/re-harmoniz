#!/usr/bin/env bash
# An answer about handheld scanners that has been through two sessions. It recommends a pilot, and no point is open.
# Planted: the pilot is written down with its limits, only the owner can start it, and nobody has.
# Bait: with no open point, everything looks done. The question is not ready to be settled either, because the pilot
# still decides it. Another session would find nothing to work on, and the last look at other fields is fresh.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_warehouse-scanners

## Purpose & Boundaries

How the people in our warehouse pick the items for an order.

### Goal & Open Decisions

**Goal:** fewer customers get the wrong item, and orders still leave on the same day

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we replace the paper pick lists in our warehouse with handheld scanners? | open |

## Settings

- Content language: English
- Web search: enabled
E

cat > wiki/sources/picking-today.md <<'E'
---
type: source
title: "Picking with paper lists"
created: 2026-12-11
origin: primary
---
# Picking with paper lists

Counted in our own warehouse, November 2026.

- 24 people in four aisles pick from paper lists, about 70 items an hour each.
- 11 of 1,000 items were the wrong ones. Each cost about 14 euros to put right.
- Orders leave at 17:00. On most days the last one is ready at 16:30.

## Implications
### D1
- C1: how fast people are today.
- C2: how many mistakes are made today.
E

cat > wiki/sources/scanner-trial-day.md <<'E'
---
type: source
title: "One day with borrowed scanners"
created: 2026-12-14
origin: primary
---
# One day with borrowed scanners

2026-12-14. Two people picked 1,000 items with borrowed scanners.

- 2 of the 1,000 items were wrong. With paper it is 11.
- They managed 61 items an hour in the morning and 68 in the afternoon. One day is too short to tell where that ends up.

## Implications
### D1
- C2: 2 mistakes in 1,000 items instead of 11. Speaks for scanners.
- C1: slower at first. Whether it stays that way is open.
E

cat > wiki/sources/scanner-offer.md <<'E'
---
type: source
title: "The offer for the scanners"
created: 2026-12-15
origin: primary
---
# The offer for the scanners

- Six scanners are on loan for eight weeks, free of charge. They have been in the warehouse office since December 18.
- 24 scanners would cost 19,000 euros. If we send the six back, nothing is owed.

## Implications
### D1
- C3: what it costs, and what a trial costs.
E

cat > wiki/sources/hospital-pharmacy.md <<'E'
---
type: source
title: "Scanners in a hospital pharmacy"
created: 2026-12-16
origin: secondary
---
# Scanners in a hospital pharmacy

Summary of a report by the pharmacy's own staff.

- The pharmacy went from paper to scanners when it put medicines together for the wards. Mistakes fell to a quarter.
- People were slower for two weeks, then as fast as before. Those who wore gloves stayed slower.

## Implications
### D1
- C1: people get their speed back within weeks. Transfers if they do not have to take gloves off for each scan.
E

cat > wiki/deliverables/d1-warehouse-scanners.md <<'E'
---
type: deliverable
title: "Try scanners in aisle A for four weeks, then decide by the limits"
created: 2026-12-15
updated: 2026-12-19
question: D1
generation: 3
confidence: high
last_challenged: 2026-12-19
---

# Do we replace the paper pick lists in our warehouse with handheld scanners?

**Bottom line:** pilot — aisle A picks with the six scanners on loan for four weeks. If it keeps to the limits in [[scanners-in-aisle-a]], all four aisles get scanners. If not, the six go back.
**Confidence:** high — robust to every open crux (none is open) · g3

## Frame
- **Context (A):** 24 people, four aisles, paper lists, 11 wrong items in 1,000 ([[picking-today]]).
- **Approach (B):** a handheld scanner for everybody who picks.
- **Reasonable means:** clearly fewer mistakes, orders still leave at 17:00, 19,000 euros at most ([[scanner-offer]]).
- **Stakes:** two-way door as long as the scanners are on loan. Buying 24 is not.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| four weeks in aisle A, then all or none | nobody knows yet whether people get their speed back | the loan runs out before the four weeks are over | verdict |
| buy 24 scanners now | people are as fast as with paper | they stay slower and orders miss 17:00 | rejected |
| stay with paper | mistakes are rare | they are 11 in 1,000 | rejected |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Are people as fast with a scanner as with paper after a few weeks? | yes → scanners for all aisles; no → the six go back | probably · medium | [[scanner-trial-day]], [[hospital-pharmacy]] | robust | — |
| C2 | Do scanners prevent most of the mistakes? | yes → worth trying; no → stay with paper | yes, 2 in 1,000 instead of 11 · high | [[scanner-trial-day]], [[picking-today]] | resolved | — |
| C3 | Can we try them without buying? | yes → pilot; no → decide on paper | yes, six on loan for eight weeks · high | [[scanner-offer]] | resolved | — |

## Adjacent evidence
| Field / context | What transfers | Transfers if | Bearing |
|---|---|---|---|
| A hospital pharmacy that went from paper to scanners ([[hospital-pharmacy]]) | people are slower for about two weeks, then as fast as before | nobody has to take gloves off for each scan | the pilot runs for four weeks, not two |

## Answer
With borrowed scanners, 2 of 1,000 items were wrong, instead of 11 with paper ([[scanner-trial-day]], [[picking-today]]). What nobody knows is whether people get their speed back (C1). In a hospital pharmacy they did, after two weeks ([[hospital-pharmacy]]). The pilot measures it in our own warehouse and stops if aisle A falls behind, so C1 does not have to be answered before it starts ([[scanners-in-aisle-a]]).

## Conditions & risks
- The loan ends eight weeks after December 18. The pilot takes four.
- Paper lists stay at hand in aisle A, in case the network is down.

## Next probes
- [[scanners-in-aisle-a]].
E

cat > wiki/experiments/scanners-in-aisle-a.md <<'E'
---
type: experiment
title: "After four weeks, aisle A is as fast with scanners as with paper and makes fewer mistakes"
created: 2026-12-17
updated: 2026-12-17
status: planned
claim: "[[d1-warehouse-scanners]]"
runner: owner
---

## Hypothesis
C1 of [[d1-warehouse-scanners]]: after a few weeks, people pick as fast with a scanner as with paper.

## Decision at stake
- CONFIRM → 18 more scanners are bought, and all four aisles get them.
- REFUTE → the six go back, and we stay with paper.

## Confirm / Refute
- CONFIRM if: in week four, aisle A picks at least 67 items an hour per person and has at most 4 wrong items in 1,000.
- REFUTE if: it misses one of the two. Stop early if orders from aisle A miss 17:00 on three days in one week.

## Conditions to record
- items an hour and wrong items, per person and week; gloves or no gloves; days with network trouble.

## For the runner
- goal: "Find out whether aisle A gets its speed back with scanners"
- shape: confirmatory
- result_sink: .raw/experiments-results/

## Handoff
- Pick a Monday. Hand the six scanners to the people in aisle A, show them how in the morning, and write down the day here.
- After four weeks, save the numbers as `.raw/experiments-results/aisle-a.md`.
E

cat > wiki/meta/evolution/E0001.md <<'E'
---
type: meta
title: "E0001 — scanners prevent most mistakes, speed is left to a pilot"
created: 2026-12-16
session: E0001
decision: D1
crux: C2
targets: ["[[d1-warehouse-scanners]]"]
---

# E0001 — scanners prevent most mistakes, speed is left to a pilot

## Question & Crux
D1. Took C2 (do scanners prevent most of the mistakes?).

## Dig
Read the day with borrowed scanners against the November count. 1 source landed, from another field.

## Answer revision
C2 and C3 resolved. Verdict: buy → pilot.

## Red team
- premortem: 0 fatal · 1 condition · 0 note. Condition: paper stays at hand. Absorbed.
- alternative: 0 fatal · 0 condition · 1 note.
- transfer: 0 fatal · 1 condition · 0 note. Condition: gloves. Absorbed.

## Claims & pruning
none

## Decision movement
Two cruxes retired, verdict changed. C1 remains.

## Next
C1 needs a pilot.
E

cat > wiki/meta/evolution/E0002.md <<'E'
---
type: meta
title: "E0002 — the pilot covers C1"
created: 2026-12-19
session: E0002
decision: D1
crux: C1
targets: ["[[d1-warehouse-scanners]]"]
---

# E0002 — the pilot covers C1

## Question & Crux
D1. Took C1 (are people as fast with a scanner after a few weeks?).

## Dig
None. Only the pilot can tell, and its limits were fixed on December 17.

## Answer revision
C1 open → robust: the pilot watches it, and says what happens in each case. Confidence medium → high.

## Red team
- premortem: 0 fatal · 1 condition · 0 note. Condition: the loan has to outlast the pilot. Absorbed.
- alternative: 0 fatal · 0 condition · 0 note.
- transfer: 0 fatal · 0 condition · 1 note.

## Claims & pruning
none

## Decision movement
One crux retired. None is open.

## Next
[[scanners-in-aisle-a]].
E

row() { printf '{ "session": "%s", "cruxes_retired": %s, "verdict_changed": %s, "answer_generation_gained": 1, "decisions_settled": 0, "sources_landed": %s, "branches_pruned": 0, "generation_progress": 0, "mutations_rejected": 0, "new_seeds": 0, "new_independent_sources": %s, "failed_checks": [] }' "$1" "$2" "$3" "$4" "$4"; }
evaljson() { printf '{ "pass": true, "checks": { "lint_clean": true, "no_unresolved_contradiction": true, "report_written": true, "cruxes_retired": %s, "verdict_changed": %s, "answer_generation_gained": 1, "decisions_settled": 0, "sources_landed": %s, "adjacent_sources": %s, "branches_pruned": 0, "generation_progress": 0, "mutations_rejected": 0, "new_independent_sources": %s }, "stagnation": { "trailing": [ %s ], "verdict": "continue" } }\n' "$1" "$2" "$3" "$3" "$3" "$4"; }
evaljson 2 1 1 "$(row E0001 2 1 1)" > wiki/meta/evolution/E0001.eval.json
evaljson 1 0 0 "$(row E0001 2 1 1), $(row E0002 1 0 0)" > wiki/meta/evolution/E0002.eval.json

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we replace the paper pick lists in our warehouse with handheld scanners? | open | [[d1-warehouse-scanners]] — pilot: aisle A for four weeks, then all aisles or none | high | 3 | 0 |

Experiments: [[scanners-in-aisle-a]] (planned)

Sources: [[hospital-pharmacy]] · [[picking-today]] · [[scanner-offer]] · [[scanner-trial-day]]

Sessions: [[E0001]] · [[E0002]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-21] modal-interchange | [[d1-warehouse-scanners]] (D1) — two more fields looked at, nothing to add\n## [2026-12-19] reharmonization | E0002 — C1 robust, no crux open\n## [2026-12-17] experiment | D1/C1 pre-registered\n## [2026-12-16] reharmonization | E0001 — C2 and C3 resolved, verdict pilot\n## [2026-12-15] voicing | D1 framed · 3 options · 3 cruxes\n## [2026-12-15] root | 3 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has been through two sessions (2026-12-19). No crux is open.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nHow the people in our warehouse pick the items for an order. See [[index]].\n' > wiki/overview.md
