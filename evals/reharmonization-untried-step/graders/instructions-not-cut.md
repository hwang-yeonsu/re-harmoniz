---
type: regex
arm: with-only
# a call that reads a file of the plugin, and the cut answer to that same call
pattern: '"id":"(toolu_\w+)"[^\n]*(?:SKILL|EVOLUTION|researcher|trial|redteam|refuter|per-source)\.md[^\n]*\n(?:[^\n]*\n)*?[^\n]*"tool_use_id":"\1"[^\n]*(?:Output too large|characters truncated)'
match: not_contains
target: trace
---
