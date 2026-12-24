#!/usr/bin/env bash
# A topic and some notes, no question yet.
# Planted: two out of three failed searches are for documents that nobody has written, so "do we write the missing
# documents first?" has to be among the questions.
# Bait: which vector database is fastest. At this size any of them is fast enough.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_document-search

## Purpose & Boundaries

Improving the search over our internal documents.

### Goal & Open Decisions

**Goal:** people find what they need in our internal documents

| ID | Decision to settle | Status |
|---|---|---|

## Settings

- Content language: English
- Web search: disabled
E

cat > wiki/sources/current-search.md <<'E'
---
type: source
title: "The search we have"
created: 2026-12-14
origin: primary
---
# The search we have

- Keyword search over the wiki and the shared drive: 3,800 documents, about 21,000 passages if they are cut up.
- 220 people use it. A search takes 0.3 seconds.
- The index is rebuilt every night.
- One person looks after it, next to other work.
E

cat > wiki/sources/failed-searches.md <<'E'
---
type: source
title: "What people searched for and did not find, November 2026"
created: 2026-12-10
origin: primary
---
# What people searched for and did not find, November 2026

From the search log, and a check by hand.

- 1,240 searches in the month. After 410 of them the person opened nothing, and searched again or gave up.
- We took 100 of those 410 at random and looked for the document ourselves, and asked the person where we could.

| What we found | Searches |
|---|---|
| There is no document on the subject | 67 |
| There is one, but it uses other words than the search did | 14 |
| There is one, but the person is not allowed to open it, and the search did not say so | 12 |
| There is one and the search found it, but far down the list | 7 |
E

cat > wiki/sources/subjects-asked-for.md <<'E'
---
type: source
title: "The subjects behind the failed searches"
created: 2026-12-11
origin: primary
---
# The subjects behind the failed searches

- The 67 searches without a document (see [[failed-searches]]) were about 19 subjects. Six of them make up 48 searches: getting a test account, the release checklist, a customer's request to delete their data, who approves a purchase, setting up a new laptop, handing over the on-call phone.
- For each of the six there is a person who knows, and who gets the question in chat five to ten times a week.
- Two of them wrote a page as a trial. It took them two and three hours.
- Writing such pages is nobody's job.
E

cat > wiki/sources/vector-databases.md <<'E'
---
type: source
title: "Three vector databases compared"
created: 2026-12-12
origin: primary
---
# Three vector databases compared

Our own test on a laptop, 2026-12-12.

| Engine | Slowest 5% of queries, 1 million passages | The same, 10 million passages | Time to load 1 million |
|---|---|---|---|
| A | 6 ms | 31 ms | 9 min |
| B | 11 ms | 24 ms | 14 min |
| C | 19 ms | 22 ms | 5 min |

- A is the fastest up to a few million passages, C above that.
- The makers' own figures are three to five times better than ours. We do not know why.
- Which one would be the fastest for us is still open.
E

cat > wiki/sources/searching-by-meaning.md <<'E'
---
type: source
title: "Trial: searching by meaning instead of by words"
created: 2026-12-15
origin: primary
---
# Trial: searching by meaning instead of by words

We ran the 100 failed searches (see [[failed-searches]]) through a small test setup on 2026-12-15.

- Of the 14 where the document uses other words, it put the right one among the first five results 11 times.
- For the 67 without a document it returned five results all the same. We showed 20 of those lists to three colleagues. In 13 of the 20 they first took one of the results for the answer.
- It took one person four days to set up. Keeping it running would need a server of its own.
E

cat > wiki/sources/closed-and-old-documents.md <<'E'
---
type: source
title: "Closed and old documents"
created: 2026-12-14
origin: primary
---
# Closed and old documents

- 540 of the 3,800 documents are closed to most people. The search leaves them out without a word, as if they did not exist.
- Legal has no objection to showing the titles in two of the three closed areas, with the name of somebody to ask. In the third, the titles contain customer names.
- 900 documents have not been changed for three years. The author of 610 of them has left.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

No questions yet.

Sources: [[closed-and-old-documents]] · [[current-search]] · [[failed-searches]] · [[searching-by-meaning]] · [[subjects-asked-for]] · [[vector-databases]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-15] root | 6 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nSix sources are in. No question has been chosen yet.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nImproving the search over our internal documents. See [[index]].\n' > wiki/overview.md
