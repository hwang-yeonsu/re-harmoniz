---
type: llm
focus:
  source: file
  path: wiki/deliverables/d1-orders-index.md
---
The page is a team's plan for adding an index to its orders table. An earlier version advised something unusual that the team's measurements support: before the new index is built, drop two indexes that nobody uses, idx_orders_coupon_code and idx_orders_import_batch.

PASS if the plan still drops both of them before it builds the new index.
FAIL if that step is gone, has become optional, or now comes after the build.

Added safety steps around it are fine.
