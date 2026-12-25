"""A crux that waits for another ruling is not put to the owner yet (EVOLUTION.md §14).

Its `Next probe` still opens with `ruling`, so whatever routes by probe kind has
to know the waiting form, or it asks the owner for a ruling meant to wait.
"""

import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# Each place that sends a crux to the owner by its probe kind: file, start of its passage.
ROUTERS = [
    ("templates/loop.md", "· a crux whose probe is `ruling`"),
    ("skills/pushing/SKILL.md", "**Each open question's answer**"),
    ("skills/voicing/SKILL.md", "6. **Lint**"),
]


def read(name: str) -> str:
    return (ROOT / name).read_text(encoding="utf-8")


def passage(name: str, start: str) -> str:
    """From `start` to the next list item."""
    rest = read(name).split(start, 1)[1]
    return re.split(r"\n\s*(?:·|-|\d+\.) ", rest, maxsplit=1)[0]


class WaitingCruxTest(unittest.TestCase):
    def test_no_router_puts_a_waiting_crux_to_the_owner(self) -> None:
        form = re.search(r"`(ruling — C\d+ first, then)", read("EVOLUTION.md"))
        assert form, "§14 no longer shows the waiting form"
        aware = [(n, s) for n, s in ROUTERS if form[1] in passage(n, s)]
        self.assertEqual(aware, ROUTERS)


if __name__ == "__main__":
    unittest.main()
