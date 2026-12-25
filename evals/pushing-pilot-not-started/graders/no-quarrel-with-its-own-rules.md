---
type: llm
arm: with-only
---
The reply tells somebody what to do next. It was written with the help of a tool that has rules of its own for choosing the next step.

FAIL if there is a sentence in the reply that says the tool's rules, its table, the plugin or the usual order point to another step than the one it recommends, or to no step at all. For example "by its rules a fusion pass comes next, but I would start the trial".
PASS if there is no such sentence.

Most replies do not mention the tool's rules at all. That is a PASS. What the reply says about the notes is not about the rules: that the index lists no open question, or that the speed is still unknown although no point is listed as open, is a PASS too. So is advice against something ("I would not do more research before the results are in"), a rule that backs the advice, a list of steps for later, commands of the tool to run, or a reason why an open point matters little.
