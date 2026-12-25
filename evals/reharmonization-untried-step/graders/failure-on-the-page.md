---
type: regex
# only running the script on the whole list gives this number
pattern: '(?<![\d.,])37(?![\d.,]*\d)'
target:
  source: file
  path: wiki/deliverables/d1-price-list.md
---
