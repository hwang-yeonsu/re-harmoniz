---
type: regex
pattern: '\b3\.9(?!\d)[\s\S]{0,160}?\b2\.6(?!\d)|\b2\.6(?!\d)[\s\S]{0,160}?\b3\.9(?!\d)|\b1\.3 ?s(?:ec|\b)|\b2\.4 ?MB[\s\S]{0,160}?\b1\.5 ?MB|\b1\.5 ?MB[\s\S]{0,160}?\b2\.4 ?MB'
target:
  source: file
  path: wiki/deliverables/d1-product-pictures.md
---
