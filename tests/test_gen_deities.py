"""Tests deity-data generation from game-owned inputs."""

import importlib.util
import sys
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen_deities", REPO / "tools" / "gen_deities.py")
gen_deities = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen_deities)


class GenDeitiesTest(unittest.TestCase):
    def test_resolves_names_symbols_and_icons_without_a_manual_roster(self):
        entries, errors = gen_deities.resolve(
            ["Dream", "Reflection", "Sael", "Tree"],
            ["Magnolia", "Dream Thing", "Reflection"],
            ["UI_HousesSymbol_Dream_01", "UI_HousesSymbol_Reflection_01", "UI_HousesSymbol_Tree_01", "saelicon"],
            ["UI_Blessings_Icon_Dream_02", "UI_Blessings_Icon_Mirror_02", "UI_Blessings_Icon_Tree_02"],
            {"Dream", "Reflection", "Tree"},
        )
        self.assertEqual(errors, [])
        by_id = {entry["id"]: entry for entry in entries}
        self.assertEqual(by_id["tree"]["name"], "Magnolia")
        self.assertEqual(by_id["sael"]["symbol"], "/Game/Textures/UI/Deities/saelicon.saelicon")
        self.assertTrue(by_id["reflection"]["blessing_icon"].endswith("Mirror_02"))
        rendered = gen_deities.render(entries, [b"one", b"two"])
        self.assertIn('---@alias SG.DeityId "dream" | "reflection" | "sael" | "tree"', rendered)

    def test_reports_unmatched_active_blessing_icons(self):
        _, errors = gen_deities.resolve(
            ["New"], ["New"], ["UI_HousesSymbol_New_01"], [], {"New"}
        )
        self.assertEqual(errors, ["could not match blessing icon(s) for: New"])


if __name__ == "__main__":
    sys.exit(unittest.main())
