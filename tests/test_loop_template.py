"""The loop template must survive the native /loop intact.

Claude Code feeds `.claude/loop.md` to every tick and cuts it at 25,000 bytes, so
whatever sits past the cut (unlocking, re-arming the next tick) silently never
reaches the model.
"""

import unittest
from pathlib import Path

NATIVE_LIMIT_BYTES = 25_000
# Room for the CONFIG values the wizard fills in: three absolute paths, mostly.
CONFIG_HEADROOM_BYTES = 1_500

TEMPLATE = Path(__file__).resolve().parent.parent / "templates" / "loop.md"


class LoopTemplateTest(unittest.TestCase):
    def test_every_step_reaches_the_model(self) -> None:
        delivered = TEMPLATE.read_bytes()[: NATIVE_LIMIT_BYTES - CONFIG_HEADROOM_BYTES]
        text = delivered.decode("utf-8", errors="ignore")
        steps = ["ARM", "LOCK", "LOAD", "JUDGE", "ACT", "RECORD", "UNLOCK", "NEXT"]
        found = [s for i, s in enumerate(steps) if f"\n{i}. {s}" in text]
        self.assertEqual(found, steps)

    def test_nothing_is_cut(self) -> None:
        self.assertLessEqual(
            len(TEMPLATE.read_bytes()), NATIVE_LIMIT_BYTES - CONFIG_HEADROOM_BYTES
        )


if __name__ == "__main__":
    unittest.main()
