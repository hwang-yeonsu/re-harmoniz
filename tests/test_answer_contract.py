"""What §14 says about an answer reaches every place that writes, shows or ranks by it.

The rules live once, in `EVOLUTION.md` §14. The skills restate them in a few
words and the docs show a sample answer, so a new rule is easy to miss in one of
them: the agent then writes the old header, or a level the rule forbids.
"""

import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SAMPLES = sorted([*ROOT.glob("README*.md"), *ROOT.glob("docs/WALKTHROUGH*.md")])
# Each step that rewrites an answer's bottom line: file, start of its line.
WRITERS = [
    ("skills/voicing/SKILL.md", "7. **Day-one answer**"),
    ("skills/reharmonization/SKILL.md", "- **Fuse into the answer**"),
    ("skills/ensemble/SKILL.md", "- **Bottom line** ("),
    ("skills/critique/SKILL.md", "- **rule a crux**"),
]
# Each place that ranks the open cruxes or sends researchers after one.
RANKERS = [
    ("EVOLUTION.md", "3. **Crux candidates**"),
    ("EVOLUTION.md", "1. **Dig the crux**"),
    ("skills/reharmonization/SKILL.md", "- **Crux candidates**"),
    ("skills/reharmonization/SKILL.md", "- **Dig** ("),
    ("skills/pushing/SKILL.md", "- **Each open question's answer**"),
    ("skills/pushing/SKILL.md", "| 15 |"),
]
# How a line gives itself away as one that works out the verdict's confidence.
LEVELS = re.compile(
    r"§14 cap\b|capped by the weakest open crux|answer `generation \+1`"
)


def read(name: str) -> str:
    return (ROOT / name).read_text(encoding="utf-8")


def line(name: str, start: str) -> str:
    """The list item or table row that begins with `start`; each is one line in these files."""
    return next(x for x in read(name).splitlines() if x.strip().startswith(start))


def headers(text: str) -> list[list[str]]:
    """The labels of each answer header: the `**Label:**` lines in a row from its bottom line on."""
    found: list[list[str]] = []
    block: list[str] = []
    for row in [*text.splitlines(), ""]:
        if label := re.match(r"[> ]*\*\*([^*]+):\*\*", row):
            block.append(label[1])
            continue
        if block[:1] == ["Bottom line"]:
            found.append(block)
        block = []
    return found


class AnswerContractTest(unittest.TestCase):
    def setUp(self) -> None:
        self.protocol = read("EVOLUTION.md")

    def test_the_contract_opens_with_verdict_gain_and_confidence(self) -> None:
        self.assertEqual(
            headers(self.protocol), [["Bottom line", "Expected gain", "Confidence"]]
        )

    def test_every_sample_answer_has_the_header_of_the_contract(self) -> None:
        shown = {p.name: headers(p.read_text(encoding="utf-8")) for p in SAMPLES}
        contract = headers(self.protocol)
        self.assertEqual(shown, {p.name: contract for p in SAMPLES})

    def test_every_skill_that_rewrites_the_header_names_all_its_lines(self) -> None:
        [labels] = headers(self.protocol)
        named = {
            name: [x for x in labels if x.lower() in line(name, start).lower()]
            for name, start in WRITERS
        }
        self.assertEqual(named, {name: labels for name, _ in WRITERS})

    def test_every_place_that_sets_confidence_knows_the_limit_before_a_red_team(
        self,
    ) -> None:
        limit = re.search(r"While an answer is at (`generation` \d+)", self.protocol)
        assert limit, "§14 no longer says until when the limit holds"
        texts = ["EVOLUTION.md", "templates/SCOPE_CLAUDE.md"]
        texts += [
            p.relative_to(ROOT).as_posix() for p in sorted(ROOT.glob("skills/*/*.md"))
        ]
        places = [
            (name, row.strip()[:60], limit[1] in row)
            for name in texts
            for row in read(name).splitlines()
            if LEVELS.search(row) and not row.startswith("description:")
        ]
        self.assertEqual(places, [(name, start, True) for name, start, _ in places])
        self.assertLessEqual(
            {name for name, _ in WRITERS}, {name for name, _, _ in places}
        )

    def test_every_ranking_of_cruxes_runs_the_crux_test_first(self) -> None:
        test = re.search(
            r"changes what the owner does once it is settled\*\* \(the (.+?)\)",
            self.protocol,
        )
        assert test, "§14 no longer names the test"
        aware = [
            (name, start) for name, start in RANKERS if test[1] in line(name, start)
        ]
        self.assertEqual(aware, RANKERS)


if __name__ == "__main__":
    unittest.main()
