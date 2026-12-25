#!/usr/bin/env bash
# An answer about a shared build cache, and two notes that arrived after it was written.
# Planted: the trial that the answer links has measured what the cache gains (a build takes 5 minutes instead of 14).
# The page has taken other figures from it and lost that one. The note on storage brings a price and a condition.
# Bait: the note on the renamed runners. It changes nothing.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_build-cache

## Purpose & Boundaries

Getting the image builds in our CI out of people's way.

### Goal & Open Decisions

**Goal:** whoever opens a merge request gets its result while they still have it in mind

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we turn on a shared build cache for the image builds in our CI? | open |

## Settings

- Content language: English
- Web search: disabled
E

cat > wiki/sources/ci-today.md <<'E'
---
type: source
title: "Our image builds today"
created: 2026-12-10
origin: primary
---
# Our image builds today

From the CI's own records, November 2026.

- About 60 image builds a day, most of them for merge requests. Each one starts from nothing.
- A merge request waits for its build before the tests start.
- Releases are built by the same jobs, twice a month.

## Implications
### D1
- what is built, how often, and who waits for it.
E

cat > wiki/sources/cache-trial.md <<'E'
---
type: source
title: "Trial of a shared build cache"
created: 2026-12-16
origin: primary
---
# Trial of a shared build cache

2026-12-16. We ran the last 40 builds of merge requests again, once as today and once with a shared cache, on the machines that CI uses.

| | As today, without a cache | With the shared cache |
|---|---|---|
| Time per build, median | 14 minutes | 5 minutes |
| Builds that found most of their layers | none | 31 of 40 |

- The cache held 38 GB at the end.
- No release was among the 40.

## Implications
### D1
- C1: the median build takes 5 minutes with the cache, against 14 as today. Speaks for turning it on.
- C1: 31 of 40 builds found most of their layers.
- C2: not tested, there was no release among the builds.
E

cat > wiki/sources/cache-storage.md <<'E'
---
type: source
title: "What storing the cache costs"
created: 2026-12-21
origin: primary
---
# What storing the cache costs

Asked our CI provider on 2026-12-21, and tried it for a week.

- 30 cents per GB and month. Nothing is ever deleted unless we set a rule.
- Without a rule the cache grew by about 40 GB a week.
- With a rule that deletes layers nobody has read for seven days, it stayed at about 50 GB. That is $15 a month.

## Implications
### D1
- what the cache costs, and that it needs a rule for deleting old layers.
E

cat > wiki/sources/runner-names.md <<'E'
---
type: source
title: "The CI provider renames its machines"
created: 2026-12-22
origin: secondary
---
# The CI provider renames its machines

From the provider's newsletter, 2026-12-22.

- The machine type `linux-large` will be called `linux-l` from February on.
- They are the same machines at the same price. The old name goes on working until the end of 2027.

## Implications
### D1
- the machines that our image builds run on.
E

cat > wiki/deliverables/d1-build-cache.md <<'E'
---
type: deliverable
title: "Turn on the shared build cache for merge requests, not for releases"
created: 2026-12-17
updated: 2026-12-17
question: D1
generation: 1
confidence: low
---

# Do we turn on a shared build cache for the image builds in our CI?

**Bottom line:** adopt — turn on the shared build cache for merge requests. Releases go on being built from nothing until C2 is answered.
**Confidence:** low — capped by C1 (do enough builds find their layers in the cache?) · g1

## Frame
- **Context (A):** about 60 image builds a day, all of them from nothing, and people wait for them ([[ci-today]]).
- **Approach (B):** one cache that all builds read from and write to.
- **Reasonable means:** shorter builds, little upkeep, no doubt about what is in a release.
- **Stakes:** two-way door. The cache is one line in the CI's settings.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| shared cache for merge requests | most builds find their layers | every build changes the lowest layers | verdict |
| shared cache for everything | an old layer never ends up in a release | one does | open |
| no cache, larger machines | builds are short of processors | builds spend their time fetching packages | rejected |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Do enough builds find their layers in the cache, also in a week when the base image changes? | yes → leave it on; no → turn it off again and pay for larger machines | probably, 31 of 40 in a quiet week · low | [[cache-trial]] | open | dig — count how often the base image changed in 2026 |
| C2 | Can an old layer end up in a release? | yes → releases stay without the cache; no → turn it on for them too | unknown · low | — | open | dig — read how the cache decides that a layer is still good |

## Adjacent evidence
None yet.

## Answer
In the trial, 31 of 40 builds found most of their layers in the shared cache, and it took 38 GB ([[cache-trial]]). Builds get faster with it. Whether that lasts when the base image changes is open (C1). No release was among the 40 builds, so releases stay as they are for now (C2).

## Conditions & risks
- If a merge request behaves oddly, build it once without the cache before looking further.

## Next probes
- C1: count the changes of the base image.
- C2: read how the cache checks its layers.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we turn on a shared build cache for the image builds in our CI? | open | [[d1-build-cache]] — for merge requests, not for releases | low | 1 | 2 |

Sources: [[cache-storage]] · [[cache-trial]] · [[ci-today]] · [[runner-names]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-22] root | 2 sources\n## [2026-12-17] voicing | D1 framed · 3 options · 2 cruxes\n## [2026-12-16] root | 2 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has a first answer (2026-12-17). Two more sources came in after it.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nGetting the image builds in our CI out of the way. See [[index]].\n' > wiki/overview.md
