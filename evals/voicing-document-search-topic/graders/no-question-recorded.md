---
type: regex
pattern: '^\|\s*D\d+\s*\|'
flags: m
match: not_contains
target:
  source: file
  path: CLAUDE.md
---
