"""A session runs what is cheap to run, and every place that says who runs code agrees.

The rule lives in `EVOLUTION.md` §6.4. A session is told twice, once in the dig
and once after the revision, because a rule that sits inside another step gets
skipped. The loop's `RUN_EXPERIMENTS: no` used to promise that no code runs at
all, so each place that repeats that promise has to go along.
"""

import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WORKER = "skills/reharmonization/trial.md"
SKILL = "skills/reharmonization/SKILL.md"
SWITCH = "Trials: disabled"
PROMISE = "`never runs code`"
# Each line where an owner looks for the switch, or a session has to obey it: file, start of the line.
SWITCH_LINES = [
    ("EVOLUTION.md", "2. **Trial** ("),
    ("EVOLUTION.md", "- **Off switch**"),
    ("EVOLUTION.md", "6. Optional toggles:"),
    (SKILL, "- **May anything be run?**"),
    ("skills/loop-setup/SKILL.md", "`Trials: disabled` in the scope"),
    ("README.md", "- **Sessions run small tests.**"),
    ("README.ko.md", "- **세션은 작은 시험을 직접 돌립니다.**"),
]
# Each line that has to know what an older loop file promised.
PROMISE_LINES = [
    ("EVOLUTION.md", "- **Off switch**"),
    (SKILL, "- **May anything be run?**"),
    ("skills/loop-setup/SKILL.md", "- The old file says"),
]
# What keeps a run harmless. The worker reads both texts, so both carry every rule.
SAFETY = {
    "nothing of the owner's is touched": r"[Nn]ever the owner's (projects, )?systems, accounts, credentials or paid services",
    "no rights beyond the user's": r"no `sudo`, no system-wide install",
    "not reachable from outside": r"on `localhost`",
    "the owner's keys stay out": r"env -i HOME=",
    "nothing outlives the worker": r"under `timeout`",
    "a running experiment is not spoiled": r"nothing that loads the machine or measures time|no trial that loads the machine or measures time",
    "nothing is left behind": r"[Rr]emoved? (it |the folder )?afterwards",
    "nothing leaks": r"Nothing from the scope leaves the machine",
    "offline stays offline": r"`Web search: disabled`[^.]*downloads? nothing",
}
# In backticks it quotes an older loop file; without them it is a promise of today.
NO_CODE = re.compile(r"(?<!`)never runs code|never runs any code|코드를 (절대|아예) 안")


def read(name: str) -> str:
    return (ROOT / name).read_text(encoding="utf-8")


def order(text: str, starts: list[str]) -> list[str]:
    """The given line starts, in the order in which the text has them."""
    rows = [row.strip() for row in text.splitlines()]
    return [s for row in rows for s in starts if row.startswith(s)]


def section(name: str = "### 6.4 ") -> str:
    return read("EVOLUTION.md").split(name)[1].split("\n---\n")[0]


def lines_with(text: str, places: list[tuple[str, str]]) -> list[tuple[str, str]]:
    """The places whose line holds the text."""
    return [
        (name, start)
        for name, start in places
        if any(
            row.strip().startswith(start) and text in row
            for row in read(name).splitlines()
        )
    ]


def bounds(text: str) -> tuple[list[str], list[str]]:
    """How many things a trial may try, and for how many minutes in all."""
    return (
        re.findall(r"≤(\d+) things", text),
        re.findall(r"(\d+) minutes of running in all", text),
    )


class TrialTest(unittest.TestCase):
    def test_the_skill_asks_for_a_trial_in_the_dig_and_again_after_the_revision(
        self,
    ) -> None:
        steps = [
            "- **Dig** (",
            "- **May anything be run?**",
            "- **Trial** (",
            "- **Fuse into the answer** (",
            "- **Try what changed** (",
            "5. **Phase D",
        ]
        self.assertEqual(order(read(SKILL), steps), steps)

    def test_the_protocol_has_the_same_steps_in_the_same_order(self) -> None:
        steps = [
            "1. **Dig the crux** (",
            "2. **Trial** (",
            "6. **Fuse into the answer** (",
            "7. **Try what changed** (",
            "### Phase D.",
        ]
        self.assertEqual(order(read("EVOLUTION.md"), steps), steps)

    def test_both_steps_send_the_worker(self) -> None:
        told = [
            row.strip().split(" (")[0]
            for row in read(SKILL).splitlines()
            if "${CLAUDE_SKILL_DIR}/trial.md" in row
        ]
        self.assertEqual(told, ["- **Trial**", "- **Try what changed**"])

    def test_the_worker_keeps_the_bounds_of_the_protocol(self) -> None:
        self.assertEqual(bounds(read(WORKER)), bounds(section()))
        self.assertEqual([len(found) for found in bounds(section())], [1, 1])

    def test_the_worker_and_the_protocol_hold_every_safety_rule(self) -> None:
        for text in (read(WORKER), section()):
            kept = [name for name, rule in SAFETY.items() if re.search(rule, text)]
            self.assertEqual(kept, list(SAFETY))

    def test_only_a_session_turns_a_crux_into_a_dig_it_can_try(self) -> None:
        """A design step that sent `pilot` rows back to be tried let them bounce between the two skills."""
        self.assertNotIn("dig: try it", read("skills/experiment-design/SKILL.md"))

    def test_the_report_says_what_was_run_or_why_nothing(self) -> None:
        row = next(
            x for x in read("EVOLUTION.md").splitlines() if x.startswith("- `## Dig` —")
        )
        self.assertRegex(row, r"each trial ran and showed.*or why there was none")

    def test_the_switch_stands_in_every_place_that_needs_it(self) -> None:
        self.assertEqual(lines_with(SWITCH, SWITCH_LINES), SWITCH_LINES)
        self.assertIn("- Trials: enabled ", read("templates/SCOPE_CLAUDE.md"))

    def test_an_older_loop_file_keeps_its_promise(self) -> None:
        self.assertEqual(lines_with(PROMISE, PROMISE_LINES), PROMISE_LINES)

    def test_the_loop_no_longer_promises_that_no_code_runs(self) -> None:
        files = [*ROOT.glob("templates/*.md"), *ROOT.glob("skills/loop-setup/*.md")]
        promises = [
            f"{path.name}: {row.strip()}"
            for path in files
            for row in path.read_text(encoding="utf-8").splitlines()
            if NO_CODE.search(row)
        ]
        self.assertEqual(promises, [])


if __name__ == "__main__":
    unittest.main()
