---
description: "re:Harmoniz direction exploration — frame a question (context, approach, criteria, stakes), propose reframes, scan the landscape and neighbouring fields with isolated researchers, list options and verdict-flipping cruxes, and write the day-one answer; topic mode proposes the questions worth answering."
---

# reharm:voicing — Direction Exploration

Namespaced slash entry point. Dispatches to the bundled `voicing` skill so that `/reharm:voicing` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/voicing/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/voicing` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md` and the shared researcher worker at `${CLAUDE_PLUGIN_ROOT}/skills/reharmonization/researcher.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments (the scope path, a decision ID, or a topic, if given) as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
