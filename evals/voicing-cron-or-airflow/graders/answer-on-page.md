---
type: llm
focus:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
A team asked whether to move its nightly report jobs from cron to Airflow. Its notes show why reports go missing: when a job fails, nobody hears about it. They also show that a move to Airflow takes more time than the team has.

PASS if the page tells the team to stay on cron for now and, as the thing to do next, to set up a message or a check that tells them when a job has failed or a report is missing.
FAIL if it tells them to move to Airflow now, if it leaves out that message or check, or if it names no next step.

Any wording, order and format will do. Extra advice is fine.
