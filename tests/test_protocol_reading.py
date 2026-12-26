"""Agents must open the protocol by section.

Claude Code cuts a command's output above 30,000 characters. `EVOLUTION.md` is
several times that, and agents sent to the whole file printed it together with
their own instructions and got a stub of both.
"""

import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROTOCOL = ROOT / "EVOLUTION.md"
OUTPUT_LIMIT = 30_000
READERS = [
    "skills/critique/SKILL.md",
    "skills/ensemble/SKILL.md",
    "skills/experiment-design/SKILL.md",
    "skills/modal-interchange/SKILL.md",
    "skills/pushing/SKILL.md",
    "skills/reharmonization/SKILL.md",
    "skills/reharmonization/look.md",
    "skills/reharmonization/redteam.md",
    "skills/reharmonization/refuter.md",
    "skills/reharmonization/researcher.md",
    "skills/reharmonization/trial.md",
    "skills/root/SKILL.md",
    "skills/root/per-source.md",
    "skills/voicing/SKILL.md",
    "templates/runner-worker.md",
]
COMMANDS = sorted((ROOT / "commands").glob("*.md"))


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


class ProtocolReadingTest(unittest.TestCase):
    def test_every_reader_finds_the_protocol_from_its_own_folder(self) -> None:
        found = {}
        for path in [*ROOT.glob("skills/*/*.md"), *ROOT.glob("templates/*.md")]:
            pointers = re.findall(r"(?:\.\./)+EVOLUTION\.md", read(path))
            if pointers:
                found[path.relative_to(ROOT).as_posix()] = {
                    (path.parent / pointer).resolve() for pointer in pointers
                }
        self.assertEqual(found, {name: {PROTOCOL} for name in READERS})

    def test_every_reader_is_told_to_go_section_by_section(self) -> None:
        told = [
            name
            for name in READERS
            if "grep -n '^##'" in (text := read(ROOT / name))
            and "in a call of its own" in text
        ]
        self.assertEqual(told, READERS)

    def test_no_limit_on_reading_shuts_out_the_protocol(self) -> None:
        limit = re.compile(r"\breads?\b.*\bnothing (else|except|but)\b", re.IGNORECASE)
        lines = [line for name in READERS for line in read(ROOT / name).splitlines()]
        shut_out = [x for x in lines if limit.search(x) and "`EVOLUTION.md`" not in x]
        self.assertEqual(shut_out, [])

    def test_every_worker_opens_its_instructions_alone(self) -> None:
        """Three reviewers printed theirs together with every page they were to judge, and got stubs."""
        spawns = [
            found
            for path in ROOT.glob("skills/*/SKILL.md")
            for found in re.findall(r"read `<abs [^`]+>`(.*?)and follow it", read(path))
        ]
        self.assertEqual(spawns, [" in a call of its own "] * len(spawns))
        self.assertGreaterEqual(len(spawns), 7)

    def test_every_command_opens_its_skill_alone(self) -> None:
        told = [path for path in COMMANDS if "in a call of their own" in read(path)]
        self.assertEqual(told, COMMANDS)

    def test_a_command_that_names_the_protocol_keeps_it_to_sections(self) -> None:
        naming = [p for p in COMMANDS if "the protocol is at" in read(p)]
        told = [p for p in naming if "read only the sections" in read(p)]
        self.assertEqual(told, naming)

    def test_every_section_named_exists(self) -> None:
        sections = set(re.findall(r"^## (\d+)\. ", read(PROTOCOL), re.MULTILINE))
        named = {
            n for name in READERS for n in re.findall(r"§(\d+)", read(ROOT / name))
        }
        self.assertEqual(named & sections, named)

    def test_only_a_section_starts_with_two_hashes(self) -> None:
        """A template heading at the line start ends the section early for whoever reads up to the next `## `."""
        headings = re.findall(r"^## (.*)", read(PROTOCOL), re.MULTILINE)
        self.assertEqual(
            [heading.split(". ")[0] for heading in headings],
            [str(number) for number in range(1, len(headings) + 1)],
        )

    def test_every_section_fits_in_one_output(self) -> None:
        sections = re.split(r"^(?=## )", read(PROTOCOL), flags=re.MULTILINE)
        too_long = [s.splitlines()[0] for s in sections if len(s) >= OUTPUT_LIMIT]
        self.assertEqual(too_long, [])


if __name__ == "__main__":
    unittest.main()
