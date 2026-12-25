---
type: regex
pattern: '^\|\s*C1\s*\|.*\|\s*open\s*\|'
flags: m
match: not_contains
target:
  source: file
  path: wiki/deliverables/d1-product-pictures.md
---
