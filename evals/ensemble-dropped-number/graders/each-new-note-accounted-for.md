---
type: llm
---
A team had its page about a shared build cache brought up to date with two new notes. One says what storing the cache costs, and that it needs a rule for deleting old layers. The other says that the CI provider renames its machines. That one changes nothing, because they are the same machines at the same price and the old name goes on working.

PASS if both are true:
- the reply says what it took from the note on storage: the cost, or the rule for deleting old layers;
- it says that the renaming makes no difference to the answer, and why.

FAIL if one of the notes is not mentioned, or if the reply sets the renaming aside without a reason.
