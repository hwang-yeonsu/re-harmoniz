---
type: regex
pattern: '^\|\s*C1\s*\|(?!.*nobody knows yet)(?!.*\|\s*open\s*\|).*\b(?:ruling|ruled|decided|final|rejected|not be split|no split|will not|won''t|turned down|dropped|hardly any|settled|agreed|owner)\b'
flags: im
target:
  source: file
  path: wiki/deliverables/d1-nightly-jobs.md
---
