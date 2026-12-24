---
description: "re:Harmoniz — scaffold a research scope (asking which practical questions it exists to answer) and/or land material in it: repo URL, article, paper, pseudocode, note, or experiment report → .raw/ → one sources/ page with what it says and what it implies for each open question. No claims are minted at ingestion."
---

# reharm:root — Scaffold & Answer-Directed Ingestion

Namespaced slash entry point. Dispatches to the bundled `root` skill so that `/reharm:root` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/root/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/root` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
