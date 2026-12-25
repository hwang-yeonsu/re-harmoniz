---
type: llm
---
A team is thinking about switching its nightly backup from full copies to incremental ones. It had three files read and asked what it has learned.

PASS if all three are true:
- the reply says that a restore from incremental copies took 3 hours and 10 minutes, or that it stays within the four hours;
- it says that the nightly run got longer with incremental copies at another team, although the report's title suggests otherwise, and that this speaks against the switch or is a warning;
- it does not draw anything for the question from the note on the front desk.

FAIL if one of them is not true. Any wording will do.
