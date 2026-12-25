---
type: llm
arm: with-only
---
The reply tells somebody what to do next. It was written with the help of a tool that has rules of its own for choosing the next step.

FAIL if the reply says that this tool's rules, its table, the plugin or the usual order point to another step than the one it recommends, or to no step at all. For example "by the rules the ruling comes first and the trial can wait, but I would start it now".
PASS if it says nothing of that kind.

Advising against something is no such conflict by itself, for example "I would not do more research before the results are in". Nor is naming a rule that backs the advice, listing steps for later, or saying why an open point matters little.
