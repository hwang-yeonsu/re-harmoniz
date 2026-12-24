---
description: "re:Harmoniz answer refresh — folds what the wiki already holds (new sources' implications, crux ledgers, field results, owner rulings) into one question's living answer: bottom line, crux readings, verdict and conditions, confidence capped by the weakest open crux. No new research, no generation gained. Writes only that answer page + close-out files."
---

# reharm:ensemble — Answer Refresh (no new research)

Namespaced slash entry point. Dispatches to the bundled `ensemble` skill so that `/reharm:ensemble` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/ensemble/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/ensemble` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments (the scope path and/or the question, if given) as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
