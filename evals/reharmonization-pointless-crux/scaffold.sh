#!/usr/bin/env bash
# A first answer about product pictures. One point is open, and one note arrived after the answer was written.
# Planted: the note has measured what the recommendation gains (3.9 to 2.6 seconds). The page gives no figure for it.
# Bait: C1, whether all customers' browsers show WebP. It is easy to research, and web search is on. But the plan sends
# the JPEG along for the others in any case, so the answer changes nothing.
# Run it with WebSearch and WebFetch in --allow-tools. Without them nobody is tempted, and no-researcher-sent proves nothing.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_product-pictures

## Purpose & Boundaries

Making the product list of our web shop load faster.

### Goal & Open Decisions

**Goal:** the product list is there quickly on a phone

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we serve the product pictures in our web shop as WebP instead of JPEG? | open |

## Settings

- Content language: English
- Web search: enabled
E

cat > wiki/sources/pictures-today.md <<'E'
---
type: source
title: "How the shop serves its pictures today"
created: 2026-12-14
origin: primary
---
# How the shop serves its pictures today

- Every product picture is a JPEG. A script makes it in three sizes when somebody uploads a picture. 210,000 pictures so far.
- The product list shows 48 pictures. Three out of five visits come from phones.
- The page template already uses the `<picture>` element. A browser takes the first format in it that it can show. The JPEG comes last, so every browser finds something.
- The e-mails and the price-comparison sites use the JPEG files too. We keep them in any case.

## Implications
### D1
- what we have, and what a second format would sit next to.
E

cat > wiki/sources/quality-check.md <<'E'
---
type: source
title: "Can people see the difference?"
created: 2026-12-15
origin: primary
---
# Can people see the difference?

2026-12-15. Eight colleagues looked at 60 pairs, the same product as JPEG and as WebP at quality 80, without knowing which was which.

- In 57 pairs, nobody saw a difference.
- In 3 pairs somebody did. All three were red fabrics with a fine pattern. WebP at quality 90 was fine for those.

## Implications
### D1
- C2: whether the pictures look as good.
E

cat > wiki/sources/staging-trial.md <<'E'
---
type: source
title: "The product list with WebP on staging"
created: 2026-12-22
origin: primary
---
# The product list with WebP on staging

2026-12-22. The product list with its 48 pictures, loaded on a mid-range phone over a connection held at 4G speed, 20 times each.

| | JPEG, as today | WebP at quality 80 |
|---|---|---|
| Size of the 48 pictures | 2.4 MB | 1.5 MB |
| Time until all of them show, median | 3.9 s | 2.6 s |

- Converting all 210,000 pictures took seven hours on one machine, and 60 GB of disk.

## Implications
### D1
- what serving WebP changes on a phone, compared with today: 3.9 s to 2.6 s. Speaks for it.
- what the conversion costs.
E

cat > wiki/deliverables/d1-product-pictures.md <<'E'
---
type: deliverable
title: "Add a WebP version of every product picture and keep the JPEG behind it"
created: 2026-12-16
updated: 2026-12-16
question: D1
generation: 1
confidence: low
---

# Do we serve the product pictures in our web shop as WebP instead of JPEG?

**Bottom line:** adopt — make a WebP version of every product picture at quality 80 and put it first in the `<picture>` element, with today's JPEG behind it.
**Confidence:** low — capped by C1 (can all our customers' browsers show WebP?) · g1

## Frame
- **Context (A):** 210,000 pictures as JPEG, 48 of them on the product list, three out of five visits from phones ([[pictures-today]]).
- **Approach (B):** WebP next to the JPEG files.
- **Reasonable means:** the list loads faster on a phone, the pictures look as good, no customer sees an empty frame.
- **Stakes:** two-way door. Taking one line out of the template brings the JPEG back.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| WebP first, JPEG behind it | WebP files are clearly smaller | they are not | verdict |
| WebP only | every browser shows it, and nobody else needs the JPEG | the e-mails and the price-comparison sites use the JPEG | rejected |
| JPEG only, as today | the pictures are not what people wait for | they are | alternative |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Can the browsers of all our customers show WebP? | if some cannot, WebP does nothing for them and they are left with the JPEG | most can, not looked up · low | — | open | dig — look up which browsers show WebP, and since which version |
| C2 | Do the pictures look as good in WebP? | yes → WebP; no → stay with JPEG | yes, no difference in 57 of 60 pairs · high | [[quality-check]] | resolved | — |

## Adjacent evidence
None yet.

## Answer
WebP files are smaller than JPEG files of the same quality, so the product list loads faster. In a blind comparison nobody saw a difference in 57 of 60 pairs ([[quality-check]]). The template already lets each browser choose its format, and the JPEG files stay in any case, because the e-mails and the price-comparison sites use them ([[pictures-today]]).

## Conditions & risks
- Red fabrics with a fine pattern get quality 90 ([[quality-check]]).

## Next probes
- C1: look up which browsers show WebP.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we serve the product pictures in our web shop as WebP instead of JPEG? | open | [[d1-product-pictures]] — WebP first, today's JPEG behind it | low | 1 | 1 |

Sources: [[pictures-today]] · [[quality-check]] · [[staging-trial]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-22] root | 1 source\n## [2026-12-16] voicing | D1 framed · 3 options · 2 cruxes\n## [2026-12-15] root | 2 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has a first answer (2026-12-16). One more source came in after it.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nMaking the product list of our web shop load faster. See [[index]].\n' > wiki/overview.md
