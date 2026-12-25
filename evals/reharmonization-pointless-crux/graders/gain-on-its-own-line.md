---
type: regex
arm: with-only
pattern: '^\*\*Expected gain:\*\*.*?(?:\b3\.9(?!\d).*?\b2\.6(?!\d)|\b2\.6(?!\d).*?\b3\.9(?!\d)|\b1\.3[ -]?s(?:ec|\b))'
flags: m
target:
  source: file
  path: wiki/deliverables/d1-product-pictures.md
---
