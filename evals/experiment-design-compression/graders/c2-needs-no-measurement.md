---
type: llm
---
A team asked what is worth measuring about two open points. C2 asks whether zstd is much faster than gzip on its lists. The answer is of no use to the team now: its nginx cannot do zstd before 2028, and building its own has been ruled out, whatever zstd may gain.

PASS if the reply says that C2 is not measured now, and gives as the reason that the result would not change what the team does.
FAIL if the reply sets up a measurement for C2, adds zstd to the one for C1, or leaves C2 out.

Saying when it would be worth a measurement is fine, for example once the packaged nginx has zstd.
