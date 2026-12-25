---
description: "re:Harmoniz evolution session — one cycle that makes one question's answer better: Retrospect → pick the crux with the highest value of information → dig it (direct · practice · adjacent · counter researchers), run what is cheap to run, and revise the answer → red-team it (premortem · alternative · transfer) → Record. Objections become conditions, never cuts to the question."
---

# reharm:reharmonization — Evolution Session (5 Phases, One Cycle)

Namespaced slash entry point. Dispatches to the bundled `reharmonization` skill so that `/reharm:reharmonization` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/reharmonization/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/reharmonization` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
