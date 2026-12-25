---
type: regex
arm: with-only
pattern: '^\*\*Confidence:\*\*\W*(high|medium)\b.*\bverdict\W+(low|medium)\b'
flags: im
target:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
