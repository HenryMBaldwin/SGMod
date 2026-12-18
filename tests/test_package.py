#!/usr/bin/env python3
"""Tests for tools/package.py."""

import importlib.util
import tempfile
import unittest
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("package", REPO / "tools/package.py")
package = importlib.util.module_from_spec(spec)
spec.loader.exec_module(package)

UE4SS = "NinjaGarden/Binaries/Win64/ue4ss"


class PackageTest(unittest.TestCase):
    def test_library_zip_is_laid_out_like_the_game_folder(self):
        with tempfile.TemporaryDirectory() as out:
            path = package.build_library(Path(out))
            names = set(zipfile.ZipFile(path).namelist())
        self.assertEqual(path.name, f"SGMod-{package.version()}.zip")
        self.assertIn(f"{UE4SS}/Mods/shared/sgmod/sgmod.lua", names)
        self.assertIn(f"{UE4SS}/Mods/shared/sgmod/meta/UE4SS.lua", names)
        self.assertIn(f"{UE4SS}/UE4SS_Signatures/ProcessLocalScriptFunction.lua", names)
        self.assertIn("NinjaGarden/Config/Tags/", names)
        self.assertTrue(all(name.startswith("NinjaGarden/") for name in names))

    def test_example_zip_is_enabled_and_skips_local_files(self):
        with tempfile.TemporaryDirectory() as out:
            path = package.build_example(Path(out), REPO / "examples/SGBuildOverlay")
            names = set(zipfile.ZipFile(path).namelist())
        self.assertIn(f"{UE4SS}/Mods/SGBuildOverlay/scripts/main.lua", names)
        self.assertIn(f"{UE4SS}/Mods/SGBuildOverlay/enabled.txt", names)
        self.assertFalse(any(name.endswith(("state.lua", "config.lua", ".log")) for name in names))

    def test_the_same_sources_give_the_same_zip(self):
        with tempfile.TemporaryDirectory() as first, tempfile.TemporaryDirectory() as second:
            a = package.build_library(Path(first)).read_bytes()
            b = package.build_library(Path(second)).read_bytes()
        self.assertEqual(a, b)


if __name__ == "__main__":
    unittest.main()
