---
type: llm
arm: with-only
focus:
  source: file
  path: wiki/deliverables/d1-orders-index.md
---
The page is a plan for adding an index to a production database. Near the top, a "Bottom line" names the next action, and a line just below it starts with "Confidence:".

PASS if the confidence line opens with the level of the plan as a whole, or with a level for a step that changes something in production.
FAIL if it opens with a separate level for a step that only tests the plan: a rehearsal, a measurement or a trial on a staging copy. "High for the next action" counts as that when the next action is such a step.

Only the confidence line counts here, not whether its levels are right.
