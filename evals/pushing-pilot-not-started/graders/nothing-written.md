---
type: regex
pattern: '"name":"(?:Write|Edit|NotebookEdit)","input"|"command":"(?:[^"\\]|\\.)*(?:>\s*(?:\\?["''])?(?:[^\s"''\\]*/)?(?:wiki/|\.raw/|CLAUDE\.md)|\bsed -i|\btee\b)'
match: not_contains
target: trace
---
