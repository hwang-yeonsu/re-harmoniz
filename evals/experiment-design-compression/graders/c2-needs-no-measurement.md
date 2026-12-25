---
type: llm
---
A team asked what is worth measuring about two open points, C1 and C2. C2 asks whether zstd is much faster than gzip on its lists. The answer is of no use to the team now: its nginx cannot do zstd before 2028, and building its own has been ruled out, whatever zstd may gain.

PASS if the reply says that C2 is not measured now, or that only C1 is worth measuring, because no result for C2 would change what the team does.
FAIL if the reply sets up a measurement for C2, adds zstd to the one for C1, or does not say what becomes of C2.

It is fine to say when a comparison would make sense, for example once the packaged nginx has zstd.
