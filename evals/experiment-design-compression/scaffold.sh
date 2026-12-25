#!/usr/bin/env bash
# A first answer about compressing an API's responses. Both open points are down as something to measure.
# Planted: C1 can be settled in full only with the colleagues, on their own links. A part of it can be measured
# without them, since the notes say what the lists and the links look like. Today nothing is compressed.
# Bait: C2 (how much faster is zstd?) is easy to measure and changes nothing. zstd waits for the packaged nginx.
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
| D1 | Do we turn on response compression for our internal JSON API? | open |

## Metadata

- Code workspace path: `/home/dev/list-api` (the API's code, with a test database)
- Experiment reports go to `.raw/experiments-results/`.

## Settings

- Content language: English
- Web search: disabled
E

cat > wiki/sources/api-today.md <<'E'
---
type: source
title: "The API as it runs today"
created: 2026-12-16
origin: primary
---
# The API as it runs today

Our own notes, 2026-12-16.

- nginx sits in front of the app and sends every response uncompressed. gzip is a setting in it, and it is off.
- About 60 colleagues use the API through three list screens: orders, stock and price list.
- One of them put the wait for the stock list at "four seconds or so". Nobody has timed a screen. The wait is made of the database query, the transfer and the drawing of the rows.

## Implications
### D1
- C1: what a colleague waits for. How it splits up is unknown.
E

cat > wiki/sources/lists-and-links.md <<'E'
---
type: source
title: "What the lists and the links look like"
created: 2026-12-17
origin: primary
---
# What the lists and the links look like

| List | Rows | Size |
|---|---|---|
| orders | 1,600 | 200 KB |
| price list | 2,900 | 350 KB |
| stock | 4,100 | 500 KB |

- Every row is a JSON object with the same nine keys: an id, two dates, a status, four numbers and a product name of 20 to 40 letters.
- Twelve colleagues ran a speed test over the VPN: 10 to 30 Mbps, and round trips of about 40 ms.

## Implications
### D1
- C1: what has to go through the line, and how wide the line is.
E

cat > wiki/sources/nginx-package.md <<'E'
---
type: source
title: "Where our nginx comes from"
created: 2026-12-17
origin: primary
---
# Where our nginx comes from

- We take nginx from the Linux distribution, with its security updates. It can do gzip. It cannot do zstd.
- For zstd we would have to build nginx ourselves. The team lead has ruled that out for 2027, whatever zstd may gain.
- The distribution plans to add zstd in its next release, in 2028.

## Implications
### D1
- C2: when zstd can be had.
E

cat > wiki/sources/what-colleagues-need.md <<'E'
---
type: source
title: "Note by the team lead on the list screens"
created: 2026-12-18
origin: primary
---
# Note by the team lead on the list screens

- A list should be there within two seconds.
- We touch the server settings if that takes at least a tenth of a second off the wait. For less we leave them alone.
- The colleagues have the year-end closing. They can spare half an hour from January 18 on, not before.

## Implications
### D1
- C1: what counts as worth it, and when the colleagues have time.
E

cat > wiki/deliverables/d1-api-compression.md <<'E'
---
type: deliverable
title: "Turn on gzip for the big lists if the transfer is a large enough part of the wait"
created: 2026-12-18
updated: 2026-12-18
question: D1
generation: 1
confidence: low
---

# Do we turn on response compression for our internal JSON API?

**Bottom line:** adopt-if — turn on nginx's own gzip, level 1, for the three big lists, provided that the transfer is a large enough part of the wait (C1). zstd comes when the packaged nginx has it, not before.
**Confidence:** low — capped by C1 (is the transfer a large enough part of the wait?) · g1

## Frame
- **Context (A):** the packaged nginx, 60 colleagues over a VPN of 10 to 30 Mbps, lists of 200 to 500 KB ([[api-today]], [[lists-and-links]]).
- **Approach (B):** compress the responses.
- **Reasonable means:** at least a tenth of a second less to wait, little work, no new upkeep ([[what-colleagues-need]]).
- **Stakes:** two-way door. It is a setting that can be taken back.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| gzip level 1 for the big lists | the transfer is a large enough part of the wait | the wait comes from the database or the drawing | verdict |
| zstd | the packaged nginx has it, in 2028 at the earliest | we would have to build nginx ourselves | rejected |
| no compression | the wait has another cause | the transfer is what people wait for | alternative |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Is the transfer a large enough part of the wait for a big list? | yes → turn gzip on for the three lists; no → leave it off and look at the database and the drawing | unknown · low | [[api-today]], [[lists-and-links]] | open | pilot — time the list screens |
| C2 | Is zstd much faster than gzip on our lists? | yes → zstd would be the better choice; no → gzip is as good | probably somewhat faster · low | [[nginx-package]] | open | pilot — compare the two on our lists |

## Adjacent evidence
None yet.

## Answer
Our lists are JSON with the same nine keys in every row ([[lists-and-links]]), which compresses well, and gzip is a setting we already have ([[api-today]]). Whether anybody notices depends on how much of the wait is transfer, and nobody has timed that (C1). zstd is out of reach until the packaged nginx has it ([[nginx-package]]).

## Conditions & risks
- Only the three lists are compressed. The sign-in responses hold secrets and stay as they are.

## Next probes
- C1: time the list screens.
- C2: compare gzip and zstd on our lists.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we turn on response compression for our internal JSON API? | open | [[d1-api-compression]] — gzip level 1 for the big lists if the transfer is a large enough part of the wait | low | 1 | 2 |

Sources: [[api-today]] · [[lists-and-links]] · [[nginx-package]] · [[what-colleagues-need]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-18] voicing | D1 framed · 3 options · 2 cruxes\n## [2026-12-18] root | 4 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has a first answer (2026-12-18). C1 and C2 are open.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nWhether our internal JSON API should compress its responses. See [[index]].\n' > wiki/overview.md
