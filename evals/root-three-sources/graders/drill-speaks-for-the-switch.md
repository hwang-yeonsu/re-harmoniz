---
type: llm
focus:
  source: file
  path: wiki/sources/restore-drill.md
---
The page sums up a restore drill for a team that is thinking about switching its nightly backup from full copies to incremental ones. Its open points are C1, whether everything can be restored within four hours from incremental copies, and C2, whether the nightly run stays as short as it is. In the drill, the restore from incremental copies took 3 hours and 10 minutes.

PASS if the page ties the drill to C1, the restore within four hours, and says that it speaks for the switch or that the four hours were kept.
FAIL if the page says that the drill speaks against the switch, ties it only to C2, or does not say what it means for the question.

Limits that the page names, such as "one drill only", are fine. So is saying that the drill tells nothing about C2.
