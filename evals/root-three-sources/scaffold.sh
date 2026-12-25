#!/usr/bin/env bash
# An answer about nightly backups with two open points, and three files in .raw/ that nobody has read yet.
# Planted: the restore drill bears on C1 and speaks for the switch. The note called "Incremental backups cut the nightly
# run" bears on C2 and speaks against the switch: the title is about the data written, and the run took longer.
# Bait: the note on the front desk. It is about backups only in name.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_nightly-backup

## Purpose & Boundaries

How we back up our file server.

### Goal & Open Decisions

**Goal:** the nightly backup is done before people start work, and we can get everything back when we need it

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we switch the nightly backup of our file server from full copies to incremental ones? | open |

## Settings

- Content language: English
- Web search: disabled
E

cat > .raw/restore-drill.md <<'E'
# Restore drill, Saturday, December 19

We put the whole file server back onto a spare machine, twice.

| Restored from | Time until everything was back |
|---|---|
| Friday's full copy | 2 h 05 min |
| the full copy of December 5 and the 13 incremental ones made after it | 3 h 10 min |

- We compared 5,000 files, picked at random, with the originals. All of them matched, both times.
- The incremental copies came from a test that has been running beside the real backup since December 5.
- Two people, one Saturday morning.
E

cat > .raw/incremental-backups-cut-the-nightly-run.md <<'E'
# Incremental backups cut the nightly run

By the archive team, November 2026. Their server is much like ours: 13 million small files, 3 TB, spinning disks, the same backup tool.

In October we stopped making a full copy every night. Since then the tool writes only what has changed. The nightly run used to push 3 TB over the network. Now it is 40 GB, and the network team is delighted.

Average of the four weeks before and the four weeks after:

| | Full copy | Incremental |
|---|---|---|
| Data written per night | 3 TB | 40 GB |
| Run started | 22:00 | 22:00 |
| Run finished | 02:50 | 05:40 |

To find out what has changed, the tool opens every single file and compares it with the day before. On spinning disks and with 13 million files, that takes most of the night. We have asked for faster disks.
E

cat > .raw/backup-for-the-front-desk.md <<'E'
# Backup for the front desk

Agreed on December 17.

- When the front desk is empty because of illness, somebody from the office team fills in: Mondays and Tuesdays the purchasing side, from Wednesday on the travel side.
- The nightly door code changes on January 4. The front desk hands out the new one.
- Whoever fills in gets the full list of visitors by 8:00 in the morning.
E

cat > wiki/sources/backup-today.md <<'E'
---
type: source
title: "Our backup today"
created: 2026-12-14
origin: primary
---
# Our backup today

- Every night at 22:00 a full copy of the file server is made: 14 million files, most of them small, 3.1 TB, on spinning disks.
- It is done at about 03:00. People start work at 06:00.
- The copies fill the backup store in five weeks. Then the oldest are deleted.
- If the file server is lost, we have promised to have everything back within four hours.

## Implications
### D1
- what we have now, and what any change has to live up to.
E

cat > wiki/deliverables/d1-nightly-backup.md <<'E'
---
type: deliverable
title: "Switch to incremental backups if they are fast enough both ways"
created: 2026-12-15
updated: 2026-12-15
question: D1
generation: 1
confidence: low
---

# Do we switch the nightly backup of our file server from full copies to incremental ones?

**Bottom line:** adopt-if — switch to a full copy every second Saturday and incremental ones in between, provided that a restore stays within four hours (C1) and the nightly run does not get longer (C2).
**Confidence:** low — capped by C1 (can we restore everything within four hours?) · g1

## Frame
- **Context (A):** 14 million mostly small files, 3.1 TB, spinning disks, a full copy every night ([[backup-today]]).
- **Approach (B):** a full copy every second Saturday, incremental ones in between.
- **Reasonable means:** done before 06:00, everything back within four hours, copies that reach back further than five weeks.
- **Stakes:** two-way door. We can go back to full copies on any night.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| incremental, with a full copy every second Saturday | restoring is fast enough and the run does not get longer | one of the two is not so | verdict |
| a full copy every night, as today | the backup store is large enough | we need copies older than five weeks | alternative |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Can we restore everything within four hours from a full copy and up to 13 incremental ones? | yes → switch; no → stay with full copies | unknown · low | [[backup-today]] | open | pilot — restore onto a spare machine |
| C2 | Does the nightly run stay as short as it is, with as many small files as we have? | yes → switch; no → stay with full copies until there are faster disks | probably shorter, since less is written · low | [[backup-today]] | open | dig — find somebody who has done it with many small files |

## Adjacent evidence
None yet.

## Answer
Full copies fill the backup store in five weeks ([[backup-today]]). Incremental ones would let us reach back for months. Whether we can afford that depends on how long a restore takes (C1) and on what the tool does with 14 million small files (C2).

## Conditions & risks
- Keep making full copies until the first restore from an incremental chain has worked.

## Next probes
- C1: a restore onto a spare machine.
- C2: ask teams with a similar server.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we switch the nightly backup of our file server from full copies to incremental ones? | open | [[d1-nightly-backup]] — switch if they are fast enough both ways | low | 1 | 2 |

Sources: [[backup-today]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-15] voicing | D1 framed · 2 options · 2 cruxes\n## [2026-12-14] root | 1 source\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has a first answer (2026-12-15). C1 and C2 are open.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nHow we back up our file server. See [[index]].\n' > wiki/overview.md
