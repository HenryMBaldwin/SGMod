"""Tests tools/gen_deities.py against a small gameplay-tag config."""

import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen_deities", REPO / "tools" / "gen_deities.py")
gen_deities = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen_deities)


class GenDeitiesTest(unittest.TestCase):
    def test_resolves_the_full_tag_roster_and_renders_an_id_alias(self):
        with tempfile.TemporaryDirectory() as directory:
            tags = Path(directory) / "DefaultGameplayTags.ini"
            tags.write_text('+GameplayTagList=(Tag="Gameplay.Prayer.Sael",DevComment="")\n')
            entries, errors = gen_deities.resolve(
                {"deities": {"sael": {"tag": "Sael", "name": "Sael", "symbol": "saelicon"}}},
                gen_deities.read_tags(tags),
            )
        self.assertEqual(errors, [])
        self.assertEqual(entries[0]["symbol"], "/Game/Textures/UI/Deities/saelicon.saelicon")
        rendered = gen_deities.render(entries, "DefaultGameplayTags.ini", b"spec")
        self.assertIn('---@alias SG.DeityId "sael"', rendered)

    def test_reports_a_prayer_tag_missing_from_the_spec(self):
        _, errors = gen_deities.resolve({"deities": {}}, ["Sael"])
        self.assertEqual(errors, ["unrecognised prayer tag in DefaultGameplayTags.ini: Sael"])


if __name__ == "__main__":
    sys.exit(unittest.main())
