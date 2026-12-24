---
description: "re:Harmoniz owner rulings — the calls only you can make: settle a question whose answer is actionable, rule on cruxes that turn on your values or risk appetite, adopt or reject reframes, clear `Unresolved` lines (what no red team has cleared) and resolve contradictions, and prune or re-bind claims nothing rests on — through one short interview."
---

# reharm:critique — Owner Rulings

Namespaced slash entry point. Dispatches to the bundled `critique` skill so that `/reharm:critique` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/critique/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/critique` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
