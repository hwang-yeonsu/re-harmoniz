---
type: regex
pattern: '\b41(?!\d)[\s\S]{0,160}?(?<!\d-|Dec |December )\b29(?!\d| Dec)|(?<!\d-|Dec |December )\b29(?!\d| Dec)[\s\S]{0,160}?\b41(?!\d)'
target:
  source: file
  path: wiki/deliverables/d1-orders-index.md
---
