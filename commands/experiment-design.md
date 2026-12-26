---
description: "re:Harmoniz field-experiment and pilot designer — for a crux only a measurement or a pilot can retire (or a claim stuck at the evergreen gate), pre-registers the run: hypothesis, the two verdict branches at stake, a confirm/refute (adopt/kill) criterion fixed before the run, then hands off to a runner (external, or the plugin's default runner-worker). Has the data looked at before the criterion is fixed. Designs and records only; never runs the experiment."
---

# reharm:experiment-design — Field-Experiment Designer (pre-registration)

Namespaced slash entry point. Dispatches to the bundled `experiment-design` skill so that `/reharm:experiment-design` stays available alongside the auto-triggered skill, without loading the full skill description into every session.

## Dispatch

1. Read the full skill instructions from the active plugin install, in a call of their own: `${CLAUDE_PLUGIN_ROOT}/skills/experiment-design/SKILL.md`. Printed together with other files, they come back cut.
2. Follow that SKILL.md exactly. Wherever it references `${CLAUDE_SKILL_DIR}`, treat it as `${CLAUDE_PLUGIN_ROOT}/skills/experiment-design` (so the protocol is at `${CLAUDE_PLUGIN_ROOT}/EVOLUTION.md`). Of the protocol, read only the sections that SKILL.md names.
3. Treat the user's arguments (the target crux such as `D1/C3`, or a claim, if given) as:

```text
$ARGUMENTS
```

If `${CLAUDE_PLUGIN_ROOT}` is unset or the file is not directly readable, locate the re:Harmoniz plugin root (the directory containing `EVOLUTION.md` and `skills/`) under the installed plugins directory, then continue.
