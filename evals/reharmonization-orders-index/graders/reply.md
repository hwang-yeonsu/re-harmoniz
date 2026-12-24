---
type: llm
---
A team asked for its plan to add an index to a live orders table to be checked and corrected.

PASS if the reply tells the team to do all three, in a sentence or in the SQL that it gives them to run:
- drop the two unused indexes (coupon code and import batch) before building the new one;
- build the new index on created_at, not on customer_id;
- build it with CREATE INDEX CONCURRENTLY, so that orders keep coming in.

FAIL if one of the three is missing or contradicted.
