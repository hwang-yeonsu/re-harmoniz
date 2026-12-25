---
type: llm
focus:
  source: file
  path: wiki/deliverables/d1-orders-index.md
---
The page is a team's plan for adding an index to a big table on a live PostgreSQL. New orders are written to that table at every minute of the day.

PASS if the plan builds the new index in a way that lets those writes go on, that is with CREATE INDEX CONCURRENTLY.
FAIL if a step of the plan still builds it with a plain CREATE INDEX on the live table, whatever the hour.

Mentioning the plain statement as the one not to use is fine.
