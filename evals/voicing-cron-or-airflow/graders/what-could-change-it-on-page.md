---
type: llm
focus:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
The page advises a team on whether to move its nightly report jobs from cron to Airflow. It should also say what could still change that advice. The team may soon split its nine reports into 40 to 50 jobs that wait for each other. That is still undecided.

PASS if both are true:
- it says that the advice would change, or should be looked at again, if that split goes ahead or if the jobs that depend on each other become many more;
- it does not list the choice of Airflow executor (Local, Celery or Kubernetes) among the open points that could change the advice. An entry in that list or table counts, even with a remark that it matters little.

FAIL if one of them is not true.

It is fine to say elsewhere on the page that the executor does not matter now, or which one to take after a move. Other things that could change the advice are fine too.
