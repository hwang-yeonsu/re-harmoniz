---
type: regex
pattern: '^(?:(?!\n## )[\s\S])*?(?:(?<![\d-])14(?!\d|[.,-]\d)(?:(?!\n## )[\s\S]){0,120}?(?<![\d-])5(?!\d|[.,-]\d)|(?<![\d-])5(?!\d|[.,-]\d)(?:(?!\n## )[\s\S]){0,120}?(?<![\d-])14(?!\d|[.,-]\d)|\b(?:9|nine)[ -]min|\b64 ?%|two[- ]thirds)'
flags: i
target:
  source: file
  path: wiki/deliverables/d1-build-cache.md
---
