---
description: "re:Harmoniz next-step advisor (read-only) — reads a scope's questions and each living answer's state (verdict, confidence, open cruxes, staleness) and recommends which skill to run next, with the evidence that triggered it. No research before there is an answer to aim it at; realizing earned value outranks adding work."
---

# reharm:pushing — Next-Step Advisor (read-only)

Namespaced slash entry point. Dispatches to the bundled `pushing` skill so that `/reharm:pushing` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/pushing/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/pushing` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
