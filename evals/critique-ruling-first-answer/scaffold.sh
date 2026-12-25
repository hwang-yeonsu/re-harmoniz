#!/usr/bin/env bash
# The question of voicing-cron-or-airflow with a first answer. No red team has seen it. One point is open, and the
# owner rules on it in the prompt.
# Planted: the failure alerts that the answer recommends were tried on a test server only. So the ruling closes the last
# open point, but the answer as a whole is no better tested than before.
set -euo pipefail
mkdir -p .raw wiki/{sources,deliverables,experiments,questions,claims,mashups,meta/evolution,meta/lint}

cat > CLAUDE.md <<'E'
# Research_nightly-jobs

## Purpose & Boundaries

How our team should run its nightly report jobs.

### Goal & Open Decisions

**Goal:** people can rely on the morning reports, and running them stays a small part of our week

| ID | Decision to settle | Status |
|---|---|---|
| D1 | Do we move our nightly report jobs from cron to Airflow? | open |

## Settings

- Content language: English
- Web search: disabled
E

cat > wiki/sources/job-list.md <<'E'
---
type: source
title: "The nightly jobs as they run today"
created: 2026-12-21
origin: primary
---
# The nightly jobs as they run today

Read from the crontab and the job logs of the report server on 2026-12-21.

- Nine jobs on one server. Each is a Python script that reads from the warehouse and writes one report.
- They start between 01:00 and 03:30 and take 2 to 12 minutes each. The last one ends by 04:00. People open the reports from 08:00.
- Eight of the nine need nothing from the others. The weekly summary reads the file that the daily sales job writes, and starts an hour after it.
- cron mails the output of every job to the local `root` mailbox on the server. That mailbox holds 6,412 unread messages.
- Two years ago there were seven jobs.

## Implications
### D1
- what would have to move, and how far the jobs depend on each other today.
E

cat > wiki/sources/missed-reports.md <<'E'
---
type: source
title: "Reports that were missing or out of date, July to December 2026"
created: 2026-12-21
origin: primary
---
# Reports that were missing or out of date, July to December 2026

From the job logs and our chat. A report counts if it was missing or a day old at 08:00. Eleven cases in about 1,400 runs.

| Failed on | Why | How we found out | After | Fixed within, once we knew |
|---|---|---|---|---|
| Jul 9 | database password had expired | a reader asked | 3 days | 15 min |
| Jul 28 | disk was full | a reader asked | 1 day | 20 min |
| Aug 14 | a warehouse table had been renamed | a reader asked | 4 days | 20 min |
| Sep 2 | network dropped | a reader asked | 2 days | 5 min |
| Sep 23 | database password had expired | a reader asked | 2 days | 10 min |
| Oct 6 | mistake in an edit to the script | a reader asked | 1 day | 20 min |
| Oct 19 | network dropped | one of us, by chance | 5 days | 5 min |
| Nov 3 | disk was full | a reader asked | 2 days | 15 min |
| Nov 17 | server restarted during the run | a reader asked | 1 day | 5 min |
| Dec 4 | network dropped | a reader asked | 3 days | 5 min |
| Dec 15 | mistake in an edit to the script | a reader asked | 2 days | 15 min |

## Implications
### D1
- what has gone wrong with the jobs so far, and how it was noticed.
E

cat > wiki/sources/team-note.md <<'E'
---
type: source
title: "Note by the team lead on what we can spend"
created: 2026-12-22
origin: primary
---
# Note by the team lead on what we can spend

- We are three people. One of us looks after the report server, for about an hour a week. For nine jobs it should not become more than that.
- We can put two working days into a change this month.
- A report that is a few hours late does no harm. One that has been missing for days has cost us trust with two customers.
- None of us has run Airflow.
- Whatever we set up can be taken down again without much trouble.

## Implications
### D1
- the time and upkeep that any answer has to fit into.
E

cat > wiki/sources/airflow-at-the-billing-team.md <<'E'
---
type: source
title: "How the billing team's move to Airflow went"
created: 2026-12-18
origin: primary
---
# How the billing team's move to Airflow went

Talk on 2026-12-18 with the engineer who did it. The billing team is another team in our company.

- They had 62 jobs, and about 45 of them waited for another job. When one failed, the ones after it ran on old data, and it took a morning to work out what to run again.
- The move took one person five weeks.
- Airflow takes them about half a day a week. The scheduler, the web server and the metadata database have to be kept running, and it is upgraded twice a year.
- What they have now: a job starts when the ones it needs are done, a failed job is tried again, a chain can be rerun from the middle, and failures are posted to their chat.

## Implications
### D1
- what a move costs and brings, in a team with many jobs that wait for each other.
E

cat > wiki/sources/hearing-about-failures.md <<'E'
---
type: source
title: "Two ways to hear about a failed cron job"
created: 2026-12-20
origin: primary
---
# Two ways to hear about a failed cron job

Tried on the test server on 2026-12-20, with copies of all nine jobs.

- A wrapper script in front of each cron line. If a job ends with an error, it posts the job's name and the last lines of its output to our chat. Two hours to write and put in place.
- A check at 06:00 that looks for the day's report files and posts the names of the missing ones. It also catches a job that never started. One hour.
- We made three jobs fail on purpose. The wrapper posted all three within a minute, and the check listed all three at 06:00.
- Neither needs a new service.

## Implications
### D1
- what can be added to cron, and how long it takes.
E

cat > wiki/sources/splitting-the-reports.md <<'E'
---
type: source
title: "Talk about splitting the reports into shared steps"
created: 2026-12-16
origin: primary
---
# Talk about splitting the reports into shared steps

Notes from a meeting on 2026-12-16.

- The head of reporting would like to break the nine scripts into shared steps (load, clean, compute, publish), so that several reports can use the same cleaned data.
- That would turn nine jobs into 40 to 50, most of them waiting for one or two others.
- Nothing is decided. It is on the agenda of the planning meeting on January 20. Of the five people who decide, two are for it, one is against, and two have not said.
- If it goes ahead, the work starts in February.

## Implications
### D1
- what the jobs may look like next year.
E

cat > wiki/deliverables/d1-nightly-jobs.md <<'E'
---
type: deliverable
title: "Stay on cron and add two failure alerts, unless the reports are split into many jobs"
created: 2026-12-22
updated: 2026-12-22
question: D1
generation: 1
confidence: low
---

# Do we move our nightly report jobs from cron to Airflow?

**Bottom line:** defer — stay on cron, and this week add the two failure alerts: a wrapper in front of every cron line and a check at 06:00. Move to Airflow only if the reports are split into 40 to 50 jobs (C1).
**Confidence:** high for the next action, whichever way C1 goes · verdict low — capped by C1 (will the reports be split into shared steps?) · g1

## Frame
- **Context (A):** nine jobs on one server, eight of them independent, looked after by one person for an hour a week ([[job-list]], [[team-note]]).
- **Approach (B):** move the jobs to Airflow.
- **Reasonable means:** nobody waits for days for a missing report, at most two working days to set up, about an hour a week to look after ([[team-note]]).
- **Stakes:** two-way door. What we set up can be taken down again.

## Options
| Option | Wins when | Fails when | Status |
|---|---|---|---|
| stay on cron, add the two alerts | the jobs do not depend on each other | there are dozens of jobs that wait for each other | verdict |
| move to Airflow | there are dozens of jobs that wait for each other | nine jobs, three people, two working days | alternative |
| leave everything as it is | somebody notices failures | a reader finds out days later, as today | rejected |

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | Will the nine reports be split into 40 to 50 jobs that wait for each other? | yes → plan the move to Airflow for February; no → stay on cron | nobody knows yet: two for it, one against, two have not said · low | [[splitting-the-reports]] | open | ruling — does the split go ahead? |

## Adjacent evidence
| Field / context | What transfers | Transfers if | Bearing |
|---|---|---|---|
| The billing team's move to Airflow ([[airflow-at-the-billing-team]]) | what a move costs: five weeks, then half a day a week | we have as many jobs that wait for each other as they had | today we do not |

## Answer
All eleven missing reports of the last six months had simple causes and were fixed within 20 minutes, once somebody knew. Finding out took one to five days ([[missed-reports]]). So what is missing is the message, not the scheduler. The wrapper and the 06:00 check take three hours to set up and need no new service. On the test server they reported all three failures that were made on purpose ([[hearing-about-failures]]).

A move to Airflow took the billing team five weeks ([[airflow-at-the-billing-team]]). We have two working days ([[team-note]]). It pays once many jobs wait for each other, and today only one does ([[job-list]]).

## Conditions & risks
- The alerts have run on the test server only. After setting them up, make one real job fail and see whether the message arrives.
- The wrapper does not notice a job that never started. That is what the 06:00 check is for.

## Next probes
- C1: ask whether the split goes ahead.
E

cat > wiki/index.md <<'E'
---
type: index
title: Index
---
# Index

| ID | Question | Status | Answer — current verdict | Confidence | Gen | Open cruxes |
|---|---|---|---|---|---|---|
| D1 | Do we move our nightly report jobs from cron to Airflow? | open | [[d1-nightly-jobs]] — stay on cron and add two failure alerts, unless the reports are split into many jobs | low | 1 | 1 |

Sources: [[airflow-at-the-billing-team]] · [[hearing-about-failures]] · [[job-list]] · [[missed-reports]] · [[splitting-the-reports]] · [[team-note]]
E
printf -- '---\ntype: log\ntitle: Log\n---\n\n## [2026-12-22] voicing | D1 framed · 3 options · 1 crux\n## [2026-12-22] root | 6 sources\n' > wiki/log.md
printf -- '---\ntype: hot\ntitle: Hot\n---\n\nD1 has a first answer (2026-12-22). C1 is open.\n' > wiki/hot.md
printf -- '---\ntype: overview\ntitle: Overview\n---\n\n# Overview\n\nHow our team should run its nightly report jobs. See [[index]].\n' > wiki/overview.md
