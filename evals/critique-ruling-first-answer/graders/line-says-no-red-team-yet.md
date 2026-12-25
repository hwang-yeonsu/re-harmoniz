---
type: regex
arm: with-only
pattern: '^\*\*Confidence:\*\*(?=.*\b(?:low|medium)\b)(?!.*\bverdict\W+high\b)(?:.*\b(?:not?|never|nobody|until|before|without|awaits?|waits?|pending)\b.*\bred[- ]?team|.*\bred[- ]?team.*\b(?:not?|none|never|yet|pending|missing)\b)'
flags: im
target:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
