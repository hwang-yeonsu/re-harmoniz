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
# Each place where an owner looks for the switch, or a session has to obey it.
SWITCH_PLACES = [
    "EVOLUTION.md",
    SKILL,
    "templates/SCOPE_CLAUDE.md",
    "README.md",
    "README.ko.md",
    "docs/SKILLS.md",
    "docs/SKILLS.ko.md",
]
NO_CODE = re.compile(r"never runs code|never runs any code|코드를 (절대|아예) 안")


def read(name: str) -> str:
    return (ROOT / name).read_text(encoding="utf-8")


def order(text: str, starts: list[str]) -> list[str]:
    """The given line starts, in the order in which the text has them."""
    rows = [row.strip() for row in text.splitlines()]
    return [s for row in rows for s in starts if row.startswith(s)]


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
        section = read("EVOLUTION.md").split("### 6.4 ")[1].split("\n---\n")[0]
        self.assertEqual(bounds(read(WORKER)), bounds(section))
        self.assertEqual([len(found) for found in bounds(section)], [1, 1])

    def test_the_report_says_what_was_run_or_why_nothing(self) -> None:
        row = next(
            x for x in read("EVOLUTION.md").splitlines() if x.startswith("- `## Dig` —")
        )
        self.assertIn("trial", row)

    def test_the_switch_stands_in_every_place_that_needs_it(self) -> None:
        self.assertEqual(
            [name for name in SWITCH_PLACES if SWITCH in read(name)], SWITCH_PLACES
        )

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
