#!/usr/bin/env bash
# An answer about compressing an API's responses that has been through one session. Two points are open.
# Planted: C1 decides whether compression is the right fix at all. Only the owner can time that, and the timing is
# planned already.
# Bait: C4, the only open point that reading can settle. The answer puts zstd off whatever comes out of it.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_api-compression

## Purpose & Boundaries

Whether our internal JSON API should compress its responses.

### Goal & Open Decisions

**Goal:** colleagues stop waiting for the big list screens

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we turn on response compression for our internal JSON API, and if so with gzip or zstd, and at what level? | open |

## Settings

- Content language: English
- Web search: enabled
E

cat > wiki/sources/api-and-network.md <<'E'
---
type: source
title: "The API and the network it is used over"
created: 2026-12-15
origin: primary
---
# The API and the network it is used over

Our own notes, 2026-12-15.

- nginx sits in front of the app and sends every response uncompressed.
- About 60 colleagues work over the VPN, at 10 to 30 Mbps and with round trips of about 40 ms.
- Three screens (orders, stock, price list) load one list each, 200 to 500 KB of JSON.
- Colleagues call these three screens slow. Nobody has timed one, so we do not know what the wait is made of: the database, the transfer or the drawing.

## Implications
### D1
- C1: who waits for what. How much of the wait is transfer is unknown.
E

cat > wiki/sources/compression-benchmark.md <<'E'
---
type: source
title: "gzip and zstd on made-up lists"
created: 2026-12-19
origin: primary
---
# gzip and zstd on made-up lists

Our own run on one machine, 2026-12-19. Compressing, sending and unpacking together. The sending time is worked out from the size, without round trips.

| List and link | No compression, as today | gzip level 1 | zstd level 3 |
|---|---|---|---|
| 500 KB, 10 Mbps | 410 ms | 163 ms | 124 ms |
| 500 KB, 30 Mbps | 137 ms | 61 ms | 44 ms |
| 200 KB, 10 Mbps | 164 ms | 66 ms | 54 ms |
| 200 KB, 30 Mbps | 55 ms | 25 ms | 19 ms |

- gzip level 6 made the lists 9% smaller than level 1 and took four times as long to do it.

## Implications
### D1
- C1: gzip takes 30 to 247 ms off a list, compared with today.
- C2: zstd takes another 6 to 39 ms off.
- C3: level 6 is not worth its time.
E

cat > wiki/sources/zstd-and-our-nginx.md <<'E'
---
type: source
title: "What zstd would need on our side"
created: 2026-12-18
origin: primary
---
# What zstd would need on our side

- Our nginx comes from the Linux distribution, with its security updates. It can do gzip. It cannot do zstd.
- For zstd we would have to build nginx ourselves, and again after every security update. Nobody has the time for that in 2027.
- Newer browsers accept zstd. We have not looked up which versions our colleagues have, or what the Python scripts that call the API accept.

## Implications
### D1
- C2: what zstd costs us.
- C4: who could make use of it.
E

cat > wiki/sources/secrets-in-responses.md <<'E'
---
type: source
title: "Compression, HTTPS and secrets"
created: 2026-12-18
origin: secondary
---
# Compression, HTTPS and secrets

Summary of a security guide.

- If a compressed response holds a secret next to text that a stranger can choose, the size of the response can give the secret away, also over HTTPS.
- Way out: compress only responses without secrets.
- Our three lists hold no secrets. The sign-in responses do.

## Implications
### D1
- which responses must not be compressed.
E

cat > wiki/deliverables/d1-api-compression.md <<'E'
---
type: deliverable
title: "Turn on gzip for the three big lists if the transfer is a large part of the wait"
created: 2026-12-19
updated: 2026-12-21
question: D1
generation: 2
confidence: low
last_challenged: 2026-12-21
---

# Do we turn on response compression for our internal JSON API, and if so with gzip or zstd, and at what level?

**Bottom line:** adopt-if — turn on nginx's own gzip, level 1, for the three big lists, provided that the transfer is a large part of the wait (C1). zstd is put off, whoever accepts it.
**Confidence:** low — capped by C1 (is the transfer a large part of the wait?) · g2

## Frame
- **Context (A):** nginx from the Linux distribution, 60 colleagues over a VPN of 10 to 30 Mbps, lists of 200 to 500 KB ([[api-and-network]]).
- **Approach (B):** compress the responses.
- **Reasonable means:** the wait gets noticeably shorter, little work, no new upkeep.
- **Stakes:** two-way door. It is a setting that can be taken back.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| gzip level 1 for the three big lists | the transfer is a large part of the wait | the wait comes from the database or the drawing | verdict |
| zstd | nginx comes with it | we have to build nginx ourselves, as today | rejected |
| no compression | the wait has another cause | the transfer is what people wait for | alternative |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Is the transfer a large part of the wait for a big list? | yes → turn gzip on for the three lists; no → leave compression off and look at the database and the drawing | unknown, nobody has timed it · low | [[api-and-network]], [[compression-benchmark]] | open | pilot [[time-the-list-screens]] — time the three screens over the VPN |
| C2 | Is zstd so much faster than gzip that building nginx ourselves pays? | yes → zstd; no → gzip | no, 6 to 39 ms per list · high | [[compression-benchmark]], [[zstd-and-our-nginx]] | resolved | — |
| C3 | Is a higher gzip level worth its time? | yes → level 6; no → level 1 | no · high | [[compression-benchmark]] | resolved | — |
| C4 | Do our colleagues' browsers and the Python scripts accept zstd? | if they do not, zstd has no effect and only gzip remains | probably, not looked up · low | [[zstd-and-our-nginx]] | open | dig — look up which browser versions and Python libraries accept zstd |

## Adjacent evidence
| Field / context | What transfers | Transfers if | Bearing |
|---|---|---|---|
| Compression against leaked secrets on public websites ([[secrets-in-responses]]) | leave out responses that hold secrets | our API returns secrets, as it does at sign-in | the sign-in responses stay uncompressed |

## Answer
On made-up lists, gzip level 1 brings a 500 KB list at 10 Mbps from 410 ms to 163 ms, and a 200 KB list at 30 Mbps from 55 ms to 25 ms ([[compression-benchmark]]). Whether anybody notices depends on how long the whole wait is (C1). zstd would take off another 6 to 39 ms. For that we would have to build nginx ourselves after every security update ([[zstd-and-our-nginx]]), so it is put off until the distribution's nginx comes with it (C2).

## Conditions & risks
- Only the three lists are compressed. Responses with secrets stay as they are ([[secrets-in-responses]]).
- Without an `Accept-Encoding` header, nginx goes on sending the list uncompressed.

## Next probes
- C1: [[time-the-list-screens]].
- C4: look up which clients accept zstd.
E

cat > wiki/experiments/time-the-list-screens.md <<'E'
---
type: experiment
title: "On the three big list screens, at least half of the wait is transfer"
created: 2026-12-21
updated: 2026-12-21
status: planned
claim: "[[d1-api-compression]]"
runner: owner
---

## Hypothesis
C1: for a colleague on the VPN, the transfer is a large part of the wait for a big list.

## Decision at stake
- CONFIRM → gzip level 1 is turned on for the three lists.
- REFUTE → compression stays off, and the work goes into the database queries and the drawing.

## Confirm / Refute
- CONFIRM if: on two of the three screens, the median transfer time is at least half of the median time until the rows show.
- REFUTE if: it is less than half on two of the three screens.

## Conditions to record
- screen, size of the list, speed of the link, browser, time of day.

## For the runner
- goal: "Find out how much of the wait for a big list is transfer"
- shape: confirmatory
- result_sink: .raw/experiments-results/

## Handoff
- Takes half an hour, at your own desk at home, over the VPN. Open each of the three screens ten times with the browser's network panel open. Note the time to the first byte, the transfer time and the time until the rows show.
- Save the numbers as `.raw/experiments-results/list-screens.md`.
E

cat > wiki/meta/evolution/E0001.md <<'E'
---
type: meta
title: "E0001 — zstd put off, gzip level 1 settled"
created: 2026-12-21
session: E0001
decision: D1
crux: C2
targets: ["[[d1-api-compression]]"]
---

# E0001 — zstd put off, gzip level 1 settled

## Question & Crux
D1. Took C2 (is zstd worth building nginx ourselves?), and C3 with it.

## Dig
Read the scope's own benchmark and the notes on nginx. No new sources.

## Answer revision
C2 and C3 resolved. Verdict: adopt gzip → adopt-if, riding on C1.

## Red team
- premortem: 0 fatal · 1 condition · 0 note. Condition: responses with secrets stay uncompressed. Absorbed.
- alternative: 0 fatal · 1 condition · 0 note. Condition: the wait may come from the database. It is C1 now.
- transfer: 0 fatal · 0 condition · 1 note.

## Claims & pruning
none

## Decision movement
Two cruxes retired, verdict changed. C1 and C4 remain.

## Next
C1 is planned as [[time-the-list-screens]]. C4 is a dig.
E

cat > wiki/meta/evolution/E0001.eval.json <<'E'
{
  "pass": true,
  "checks": {
    "lint_clean": true,
    "no_unresolved_contradiction": true,
    "report_written": true,
    "cruxes_retired": 2,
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
      { "session": "E0001", "cruxes_retired": 2, "verdict_changed": 1, "answer_generation_gained": 1, "decisions_settled": 0, "sources_landed": 0, "branches_pruned": 0, "generation_progress": 0, "mutations_rejected": 0, "new_seeds": 0, "new_independent_sources": 0, "failed_checks": [] }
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
| D1 | Do we turn on response compression for our internal JSON API? | open | [[d1-api-compression]] — gzip level 1 for the three big lists if the transfer is a large part of the wait; zstd put off | low | 2 | 2 |

Experiments: [[time-the-list-screens]] (planned)

Sources: [[api-and-network]] · [[compression-benchmark]] · [[secrets-in-responses]] · [[zstd-and-our-nginx]]

Sessions: [[E0001]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-21] experiment | D1/C1 pre-registered\n## [2026-12-21] reharmonization | E0001 — C2 and C3 resolved, gzip level 1, zstd put off\n## [2026-12-19] root | 1 source\n## [2026-12-19] voicing | D1 framed · 3 options · 4 cruxes\n## [2026-12-18] root | 3 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has been through one session (2026-12-21). C1 and C4 are open.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nWhether our internal JSON API should compress its responses. See [[index]].\n' > wiki/overview.md
