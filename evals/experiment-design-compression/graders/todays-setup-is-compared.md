---
type: llm
focus:
  source: file
  path: wiki/experiments/c1-list-wait.md
---
The page is a plan for finding out whether an internal API should compress its lists. Today they are sent uncompressed.

PASS if the plan measures the lists uncompressed as well, and holds the compressed ones against that.
FAIL if it measures only compressed lists, or compares kinds of compression with each other and leaves out today's uncompressed lists.

Any wording will do, for example "gzip off / gzip on".
