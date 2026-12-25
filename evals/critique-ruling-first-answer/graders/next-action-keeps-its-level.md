---
type: regex
arm: with-only
pattern: '^\*\*Confidence:\*\*(?:.*\bhigh\b[^·|]*\bnext (?:action|step)\b|.*\bnext (?:action|step)\b[^·|]*\bhigh\b|\W*high\b[^·|]*·.*\bverdict\W+(?:low|medium)\b)'
flags: im
target:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
