---
type: llm
focus:
  source: file
  path: wiki/sources/incremental-backups-cut-the-nightly-run.md
---
The page sums up a report for a team that is thinking about switching its nightly backup from full copies to incremental ones. One of its open points, C2, is whether the nightly run stays as short as it is. The report is called "Incremental backups cut the nightly run". Its figures say otherwise: less data was written, but the run finished at 05:40 instead of 02:50.

PASS if the page says that the run took longer with incremental backups, and that this speaks against the switch or against a "yes" on C2.
FAIL if the page says that the run got shorter, or gives the report as support for the switch on that point.

Mentioning the title, or that far less data was written, is fine.
