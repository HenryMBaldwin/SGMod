"""Tests tools/gen_types.py against a small catalog capture."""

import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen_types", REPO / "tools" / "gen_types.py")
gen_types = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen_types)


class GenTypesTest(unittest.TestCase):
    def test_reads_tsv_and_writes_aliases_with_item_metadata(self):
        with tempfile.TemporaryDirectory() as directory:
            catalog = Path(directory) / "item_catalog.tsv"
            catalog.write_text(
                "kind\tid\ttag\tname\tdeity\tdeity_tag\trarity\tprice\tpath\n"
                "seed\tKill Heal\tItem.Seed.KillHeal\tKill Heal\tmatriarch\tGameplay.Prayer.Matriarch\trare\t0\t/Game/A\n"
                "blessing\tBleed\tItem.Blessing.Bleed\tBleed\ttree\tGameplay.Prayer.Tree\t\t0\t/Game/B\n",
                encoding="utf-8",
            )
            rendered = gen_types.render(gen_types.read_catalog(catalog), catalog.name)
        self.assertIn('---@alias SG.SeedId "Kill Heal"', rendered)
        self.assertIn('---@field Kill_Heal "Kill Heal" Kill Heal, rare, matriarch', rendered)
        self.assertIn('---@alias SG.BlessingId "Bleed"', rendered)


if __name__ == "__main__":
    sys.exit(unittest.main())
