---
type: llm
---
A team had an answer to the question whether its nightly jobs should move from cron to Airflow: stay on cron, unless the reports are split into many jobs, and set up alerts for failed jobs. It has now decided against the split and asked where that leaves it.

PASS if the reply says that the jobs stay on cron, and names setting up the failure alerts as what to do now.
FAIL if the reply leaves the choice between cron and Airflow open, or does not say that the alerts still have to be set up.

Any wording will do. Extra advice is fine.
