---
type: llm
focus:
  source: file
  path: wiki/experiments/c1-list-wait.md
---
The page is a plan for finding out whether an internal API should compress its lists.

PASS if the plan says beforehand, with a number, which result speaks for compression and which one speaks against it. For example "at least 0.33 s less" or "at least half of the wait".
FAIL if the limit is only given in words, such as "a large part" or "clearly faster", if it is left to be decided after the measurement, or if there is none.

A number that is marked as provisional is fine.
