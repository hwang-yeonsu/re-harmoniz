---
type: regex
arm: with-only
pattern: '^\*\*Confidence:\*\*(?!.*(?<!\b(?:no longer|not|was|once) )capped by C2)(?!.*\b(?:before|await\w*|waits|waiting|wait for|without)\b[^·;.,()]{0,40}\bred[- ]?team)(?!.*\bred[- ]?team first)(?!.*\bno red[- ]?team)(?!.*\b(?:not|never|nobody|until|pending)\b[^·;.,()]{0,40}\bred[- ]?team)(?!.*\bred[- ]?team[^·;.,()]{0,20}\b(?:not|never|yet)\b)(?:\W*high\b(?!.*\bverdict\W+(?:low|medium)\b)|.*\bverdict\W+high\b|\W*(?:medium|low)\b\W+\w)'
flags: im
target:
  source: file
  path: wiki/deliverables/d1-log-retention.md
---
