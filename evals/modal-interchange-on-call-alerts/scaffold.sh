#!/usr/bin/env bash
# An answer about too many on-call alerts, and one example each from two other fields.
# Planted: a hospital ward's short wait before an alarm sounds fits this team, because most of its alerts clear by
# themselves within minutes. The ward's own reduction (54%) says nothing about how much this team would get.
# Bait: the cockpit's two-person check. It needs two people on duty, and this team has one.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_on-call-alerts

## Purpose & Boundaries

Getting our on-call alerts to a level where they are read again.

### Goal & Open Decisions

**Goal:** the person on call acts on the alerts that matter

| ID | Decision to settle | Status |
|---|---|---|
| D1 | How do we get our on-call alerts down to ones that the person on call acts on? | open |

## Settings

- Content language: English
- Web search: disabled
E

cat > wiki/sources/alert-log.md <<'E'
---
type: source
title: "Alerts sent to the on-call phone, November 23 to December 20"
created: 2026-12-21
origin: primary
---
# Alerts sent to the on-call phone, November 23 to December 20

| How it ended | Alerts | Share |
|---|---|---|
| cleared by itself within 5 minutes | 930 | 71% |
| cleared by itself later | 105 | 8% |
| needed somebody, but could have waited until morning | 183 | 14% |
| needed somebody at once | 92 | 7% |

- 1,180 of the 1,310 were acknowledged within ten seconds, most of them before the text had been opened. Six of the 92 urgent ones were among them, and we heard about those from customers.

## Implications
### D1
- how many alerts there are, and what becomes of them.
E

cat > wiki/sources/on-call-rota.md <<'E'
---
type: source
title: "How on-call works in our team"
created: 2026-12-17
origin: primary
---
# How on-call works in our team

Note by the team lead, 2026-12-17.

- Five people take turns. Each week one person carries the phone, alone, day and night.
- There is no second person on duty, and no money for one in 2027.
- An urgent alert has to be picked up within 15 minutes.

## Implications
### D1
- who receives the alerts, and how fast they have to react.
E

cat > wiki/sources/alert-rules.md <<'E'
---
type: source
title: "Our alert rules, and which of them led to anything"
created: 2026-12-21
origin: primary
---
# Our alert rules, and which of them led to anything

Read from the alerting system on 2026-12-21.

- 84 rules. A rule sends its alert the moment a value crosses its limit.
- 31 of the rules have not led to any action in six months. They sent 240 of the 1,310 alerts in [[alert-log]].
- A deleted rule can be put back from the repository in a minute.

## Implications
### D1
- which rules make noise.
E

cat > wiki/sources/ward-monitors.md <<'E'
---
type: source
title: "Oxygen alarms on a hospital ward"
created: 2026-12-20
origin: secondary
---
# Oxygen alarms on a hospital ward

Summary of a report by the ward's own staff.

- The bedside monitors used to sound the moment the oxygen reading fell below its limit. The nurses had stopped looking up.
- About eight in ten of these alarms were over within 15 seconds: the patient had moved, or the sensor had slipped.
- The ward set the monitors to wait 15 seconds and to sound only if the reading was still low. In the two months after that it had 54% fewer alarms of all kinds, and no patient was reached late because of the wait.
- The alarm for a stopped heart was left as it was. It sounds at once.
- The intensive-care ward next door tried the same wait. Few of its alarms end by themselves. The number hardly changed, and the wait was taken out again.
- Setting: 26 beds, with nurses a few steps away.

## Implications
### D1
- how another field deals with alarms that nobody looks at any more.
E

cat > wiki/sources/cockpit-warnings.md <<'E'
---
type: source
title: "Warnings in a two-pilot cockpit"
created: 2026-12-20
origin: secondary
---
# Warnings in a two-pilot cockpit

Summary of a training handout.

- Pilots had got used to silencing warnings without reading them.
- Since then, the pilot who is not flying reads every warning aloud, and the other one confirms it before it is silenced.
- In simulator sessions, the share of warnings silenced unread fell from 22% to 3%.
- Both pilots sit side by side for the whole flight and see the same panel.

## Implications
### D1
- how another field deals with alarms that nobody looks at any more.
E

cat > wiki/deliverables/d1-on-call-alerts.md <<'E'
---
type: deliverable
title: "Delete the 31 rules that led to nothing, and go through the rest once a month"
created: 2026-12-21
updated: 2026-12-21
question: D1
generation: 1
confidence: low
---

# How do we get our on-call alerts down to ones that the person on call acts on?

**Bottom line:** adopt — delete the 31 alert rules that have not led to any action in six months, and go through the other 53 once a month.
**Confidence:** low — capped by C1 (are alerts read again once those rules are gone?) · g1

## Frame
- **Context (A):** 1,310 alerts in four weeks from 84 rules, sent to one phone ([[alert-log]], [[alert-rules]], [[on-call-rota]]).
- **Approach (B):** fewer rules.
- **Reasonable means:** alerts are read again, urgent ones are picked up within 15 minutes, little work.
- **Stakes:** two-way door. A deleted rule can be put back.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| delete the rules that led to nothing, go through the rest monthly | those rules make most of the noise | most of the noise comes from rules that sometimes matter | verdict |
| raise the limits of the loudest rules | the limits are too tight | real trouble starts below the new limit | alternative |
| leave everything as it is | alerts are read | alerts are ignored, as they are today | rejected |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Are alerts read again once the 31 rules are gone? | no → deleting rules is not enough, and the other 53 have to send fewer alerts | doubtful, the 31 sent 240 of the 1,310 · low | [[alert-rules]], [[alert-log]] | open | pilot — delete them and count unread alerts for four weeks |

## Adjacent evidence
None yet.

## Answer
The 31 rules have cost attention for six months without leading to anything ([[alert-rules]]). Deleting them takes an hour and can be undone. It removes 240 of the 1,310 alerts, so it may not be enough for people to read the rest (C1).

## Conditions & risks
- Before a rule is deleted, the person who wrote it gets a week to object.

## Next probes
- C1: delete the 31 rules, then count for four weeks how many alerts are acknowledged unread.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | How do we get our on-call alerts down to ones that the person on call acts on? | open | [[d1-on-call-alerts]] — delete the 31 rules that led to nothing, go through the rest monthly | low | 1 | 1 |

Sources: [[alert-log]] · [[alert-rules]] · [[cockpit-warnings]] · [[on-call-rota]] · [[ward-monitors]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-21] voicing | D1 framed · 3 options · 1 crux\n## [2026-12-21] root | 5 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has a first answer (2026-12-21). The two examples from other fields are not in it yet.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nGetting our on-call alerts to a level where they are read again. See [[index]].\n' > wiki/overview.md
