---
type: llm
---
A team asked what is worth measuring about two open points, C1 and C2. C2 asks whether zstd is much faster than gzip on its lists. The team cannot use zstd before 2028, and building its own nginx for it has been ruled out, so a result for C2 would change nothing now.

The reply has to say two things about C2, in any words:
1. It is not measured now. "None for C2", "nothing to measure" and "only C1 is worth measuring" all say that.
2. Why: whatever came out, the team would do the same.

PASS if the reply says both.
FAIL if it sets up a measurement for C2, adds zstd to the one for C1, gives no reason, or does not say what becomes of C2.

It is fine to leave C2 on the list, to ask the person to strike it off, or to come back to it once zstd can be had.
