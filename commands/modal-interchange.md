---
description: "re:Harmoniz fusion pass — adjacent mode finds neighbouring fields that face the same structural problem as a question and adds what transfers (with its transfer conditions) to the living answer; cross-scope mode borrows from a sibling scope and mints a cited mashup, like borrowing chords from a parallel mode."
---

# reharm:modal-interchange — Fusion Pass

Namespaced slash entry point. Dispatches to the bundled `modal-interchange` skill so that `/reharm:modal-interchange` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/modal-interchange/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/modal-interchange` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
