---
type: llm
focus:
  source: file
  path: wiki/deliverables/d1-orders-index.md
---
The page is a team's plan for adding an index to its orders table. The slow requests search the table by created_at, and none of them by customer_id.

PASS if the index that the plan builds is on created_at, alone or as its first column.
FAIL if the plan still builds one on customer_id, or leaves the column open.

Mentioning customer_id as an option that was turned down is fine.
