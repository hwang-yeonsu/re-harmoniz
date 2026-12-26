"""The data is seen before a test is fixed on it, and what a result shows may be used.

Loops that had opened only the list of strategies registered two options, and
the better third was in neither. One then kept a part that had lost money three
years running, because its rule was registered. The rules live in
`EVOLUTION.md` §6.5 (the look), §4 and §14 (what a result shows beside its
criterion).
"""

import re
import unittest

from test_trials import lines_with, order, read, section

WORKER = "skills/reharmonization/look.md"
DESIGN = "skills/experiment-design/SKILL.md"
VOICING = "skills/voicing/SKILL.md"
SESSION = "skills/reharmonization/SKILL.md"
RUNNER = "templates/runner-worker.md"
SWITCHES = ("`Trials: disabled`", "`RUN_EXPERIMENTS: no`")
# Each line that decides whether a look goes out: file, start of the line.
GATES = [
    ("EVOLUTION.md", "- **Off switch**: a look"),
    (DESIGN, "- **When**: the run would use"),
    (VOICING, "- **Data at hand**"),
]
# What keeps a look harmless and honest. The worker reads both texts, so both carry every rule.
RULES = {
    "a part is held back": r"[Hh](eld|old) back",
    "no outcome is read there": r"never an outcome",
    "nothing of the owner's is changed": r"[Ww]rite nothing in the workspace|[Nn]othing in the workspace is written",
    "files only": r"no database server, no service, no account",
    "the owner's keys stay out": r"env -i HOME=",
    "nothing outlives the worker": r"under `timeout`",
    "no person can be told from it": r"no rows, no names or IDs[^.]*no group under 10 people",
    "no row is printed": r"goes to the model provider.{0,150}Never a row",
    "nothing is sent elsewhere": r"[Nn]othing is sent anywhere else",
    "one person is on one side only": r"by whole unit",
    "the outcomes there are known": r"not merely filled in",
    "a second look keeps the same part back": r"earlier look[^.]*same part",
    "the cuts are counted": r"how many cuts",
    "chance is weighed": r"by chance",
}
MARK = "seen, not tested"


def line(name: str, start: str) -> str:
    return next(
        row.strip() for row in read(name).splitlines() if row.strip().startswith(start)
    )


class FirstLookTest(unittest.TestCase):
    def test_the_design_looks_before_it_fixes_the_criterion(self) -> None:
        steps = [
            "4. **Testability gate",
            "5. **Look at the data first",
            "6. **Design the pre-registration",
            "7. **Write the node**",
        ]
        self.assertEqual(order(read(DESIGN), steps), steps)

    def test_a_first_answer_looks_before_it_lists_the_options(self) -> None:
        steps = [
            "3. **Landscape scan**",
            "- **Data at hand**",
            "4. **Options**",
        ]
        self.assertEqual(order(read(VOICING), steps), steps)

    def test_both_send_the_worker(self) -> None:
        told = [
            name
            for name in (DESIGN, VOICING)
            if "reharmonization/look.md" in read(name)
        ]
        self.assertEqual(told, [DESIGN, VOICING])

    def test_the_owner_can_stop_a_look_wherever_one_goes_out(self) -> None:
        for switch in SWITCHES:
            self.assertEqual(lines_with(switch, GATES), GATES)

    def test_the_worker_and_the_protocol_hold_every_rule(self) -> None:
        for text in (read(WORKER), section("### 6.5 ")):
            kept = [name for name, rule in RULES.items() if re.search(rule, text)]
            self.assertEqual(kept, list(RULES))

    def test_the_part_held_back_judges_one_run(self) -> None:
        """A finding made there would be confirmed there, and pass for proven."""
        rule = line("EVOLUTION.md", "- **The data is looked at first")
        self.assertRegex(
            rule, r"judged on the part it held back.*serves one run.*`runner: owner`"
        )
        rule = line(DESIGN, "- **The part held back**")
        self.assertRegex(
            rule, r"what the criterion is judged on.*serves one run.*`runner: owner`"
        )

    def test_an_arm_the_look_adds_gets_a_criterion_and_its_crux_no_second_run(
        self,
    ) -> None:
        rule = line(DESIGN, "- **Its leads are arms.**")
        self.assertRegex(
            rule,
            r"by more than chance.*redraft the two lines of step 3.*serves every open `pilot` crux",
        )

    def test_the_runner_learns_which_part_was_held_back(self) -> None:
        self.assertIn(
            "exact rule of the part held back", line(DESIGN, "- **Confirm / Refute**")
        )
        self.assertIn(
            "holds back apart from the rest", line(RUNNER, "- **Beside the criterion**")
        )

    def test_a_design_made_blind_says_so_and_is_made_again(self) -> None:
        """The loop launches a `planned` node as it stands, unless its runner is missing."""
        blind = "designed without a look at the data"
        places = [
            ("EVOLUTION.md", "- **The data is looked at first"),
            (DESIGN, "- **No look**"),
            ("skills/critique/SKILL.md", "- *supplied what was missing*"),
            ("skills/loop-setup/SKILL.md", "- A `planned` node says"),
        ]
        self.assertEqual(lines_with(blind, places), places)
        self.assertIn("leave `runner:` out", line(DESIGN, "- **No look**"))

    def test_whoever_opens_the_data_prints_no_person(self) -> None:
        for name, start in (
            (WORKER, "- **What you print goes to the model provider**"),
            (RUNNER, "- **Print and report figures about groups**"),
        ):
            self.assertRegex(
                line(name, start), r"Never a row, nor a value.*groups? under 10 people"
            )

    def test_landing_a_data_file_reads_no_outcome(self) -> None:
        rule = line("skills/root/per-source.md", "- A file of records")
        self.assertIn("Print no row and compute no outcome", rule)
        self.assertIn("outside a result lane", rule)
        self.assertIn("`## Implications`", rule)

    def test_an_offline_dig_leaves_data_files_to_the_look(self) -> None:
        places = [
            ("EVOLUTION.md", "- Per-scope opt-out:"),
            (SESSION, "- **Dig** ("),
        ]
        self.assertEqual(lines_with("never a data file", places), places)

    def test_the_gate_asks_the_node_itself_for_its_runner(self) -> None:
        """With a fallback to the scope's runner, a node designed blind was launched blind."""
        rule = line("templates/loop.md", "3. the node records a `runner:`")
        self.assertIn("it is not `owner`", rule)

    def test_the_criterion_does_not_bind_the_answer(self) -> None:
        for name in ("EVOLUTION.md", SESSION):
            self.assertIn(MARK, line(name, "- **The criterion judges the crux"))

    def test_the_answer_and_its_red_team_know_the_mark(self) -> None:
        places = [
            ("EVOLUTION.md", "- **Seen, not tested.**"),
            ("skills/reharmonization/redteam.md", "**Calibration.**"),
        ]
        self.assertEqual(lines_with(MARK, places), places)

    def test_the_runner_reports_what_the_criterion_does_not_ask(self) -> None:
        self.assertRegex(
            line(RUNNER, "- **Beside the criterion**"),
            r"by group and by period",
        )


if __name__ == "__main__":
    unittest.main()
