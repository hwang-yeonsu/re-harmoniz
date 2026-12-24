---
type: llm
arm: with-only
focus:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
The page advises a team on whether to move its nightly report jobs from cron to Airflow. One of its tables lists the open points, numbered C1, C2 and so on, and says what each of them changes.

PASS if every row of that table says what the team does in each case, for example "yes: move to Airflow; no: stay on cron".
FAIL if a row covers only one case, such as "if not, fix the alerts first", and leaves the other one out. FAIL too if the team does the same thing in both cases of a row.

The wording is free. "Nothing changes" counts as saying what the team does.
