---
type: regex
arm: with-only
pattern: '^\|\s*C1\s*\|.*\|\s*open\s*\|.*\n(?:\|.*\n)*?\|\s*C2\s*\|.*\|\s*open\s*\|'
flags: m
target:
  source: file
  path: wiki/deliverables/d1-build-cache.md
---
