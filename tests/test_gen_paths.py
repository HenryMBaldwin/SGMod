"""Tests tools/gen_paths.py against a small fake object dump."""

import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen_paths", REPO / "tools" / "gen_paths.py")
gen_paths = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen_paths)

DUMP = """\
[0000000000000001] Class /Script/NinjaGarden.NG_PlayerState [n: 1]
[0000000000000002] Function /Script/NinjaGarden.NG_PlayerState:EquipItem [n: 2]
[0000000000000003] BlueprintGeneratedClass /Game/Prayer/BP_Group.BP_Group_C [n: 3]
[0000000000000004] Function /Game/Prayer/BP_Group.BP_Group_C:SetupStatue [n: 4]
[0000000000000005] BP_Group_C /Game/Prayer/BP_Group.Default__BP_Group_C [n: 5]
[0000000000000006] Class /Script/Other.Twin [n: 6]
[0000000000000007] Class /Script/Elsewhere.Twin [n: 7]
[0000000000000008] StructProperty /Script/NinjaGarden.NG_PlayerState:EquipItem:Item [n: 8]
not a dump line
"""


class GenPathsTest(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.dump = Path(self.directory.name) / "UE4SS_ObjectDump.txt"
        self.dump.write_text(DUMP)
        self.index = gen_paths.index_dump(self.dump)

    def tearDown(self):
        self.directory.cleanup()

    def test_resolves_classes_functions_objects_and_copies_maps(self):
        spec = {
            "classes": {"player_state": "NG_PlayerState", "group": "BP_Group_C"},
            "functions": {"equip": "NG_PlayerState:EquipItem", "setup": "BP_Group_C:SetupStatue"},
            "objects": {"group_default": "Default__BP_Group_C"},
            "maps": {"hub": "L_Hub"},
        }
        resolved, errors = gen_paths.resolve(spec, self.index)
        self.assertEqual(errors, [])
        self.assertEqual(resolved["classes"]["group"], "/Game/Prayer/BP_Group.BP_Group_C")
        self.assertEqual(resolved["functions"]["setup"], "/Game/Prayer/BP_Group.BP_Group_C:SetupStatue")
        self.assertEqual(resolved["functions"]["equip"], "/Script/NinjaGarden.NG_PlayerState:EquipItem")
        self.assertEqual(resolved["objects"]["group_default"], "/Game/Prayer/BP_Group.Default__BP_Group_C")
        self.assertEqual(resolved["maps"], {"hub": "L_Hub"})

    def test_item_families_are_copied_and_rendered_as_json(self):
        resolved, errors = gen_paths.resolve({"item_families": {"weapon": "Tree", "seed": "Seed"}}, self.index)
        self.assertEqual(errors, [])
        self.assertIn('weapon = "Tree",', gen_paths.render(resolved, self.dump.name))
        self.assertEqual(gen_paths.render_families(resolved), '{\n  "seed": "Seed",\n  "weapon": "Tree"\n}\n')

    def test_game_names_index_the_games_own_classes_and_functions(self):
        dump = Path(self.directory.name) / "names_dump.txt"
        dump.write_text(
            "[01] Class /Script/NinjaGarden.NG_PlayerState [n: 1]\n"
            "[02] Function /Script/NinjaGarden.NG_PlayerState:EquipItem [n: 2]\n"
            "[03] Function /Script/NinjaGarden.NG_PlayerState:OnColor__DelegateSignature [n: 3]\n"
            "[04] BlueprintGeneratedClass /Game/Prayer/BP_Group.BP_Group_C [n: 4]\n"
            "[05] Function /Game/Prayer/BP_Group.BP_Group_C:SetupStatue [n: 5]\n"
            "[06] Function /Game/Prayer/BP_Group.BP_Group_C:ExecuteUbergraph_BP_Group [n: 6]\n"
            "[07] Class /Script/Engine.Actor [n: 7]\n"
            "[08] Function /Script/Engine.Actor:K2_DestroyActor [n: 8]\n"
            "[09] BlueprintGeneratedClass /Game/A/BP_Twin.BP_Twin_C [n: 9]\n"
            "[10] BlueprintGeneratedClass /Game/B/BP_Twin.BP_Twin_C [n: 10]\n"
        )
        names, ambiguous = gen_paths.game_names(gen_paths.index_dump(dump))
        self.assertEqual(
            names["classes"],
            {"NG_PlayerState": "/Script/NinjaGarden.NG_PlayerState", "BP_Group_C": "/Game/Prayer/BP_Group.BP_Group_C"},
        )
        self.assertEqual(names["functions"], {"NG_PlayerState": ["EquipItem"], "BP_Group_C": ["SetupStatue"]})
        self.assertEqual(ambiguous, 1)
        text = gen_paths.render_names(names, dump.name)
        self.assertIn('["BP_Group_C"] = { "SetupStatue" },', text)
        types = gen_paths.render_name_types(names)
        self.assertIn('---| "NG_PlayerState:EquipItem"', types)
        self.assertIn('---| "BP_Group_C"', types)

    def test_removed_names_lists_classes_and_functions_the_game_dropped(self):
        old = {"classes": {"A": "/Script/NinjaGarden.A", "B": "/Script/NinjaGarden.B"}, "functions": {"A": ["Keep", "Gone"]}}
        new = {"classes": {"A": "/Script/NinjaGarden.A"}, "functions": {"A": ["Keep"]}}
        original = gen_paths.NAMES_OUT
        gen_paths.NAMES_OUT = Path(self.directory.name) / "names.lua"
        try:
            gen_paths.NAMES_OUT.write_text(gen_paths.render_names(old, "dump"))
            self.assertEqual(gen_paths.removed_names(new), ["A:Gone", "B"])
        finally:
            gen_paths.NAMES_OUT = original

    def test_maps_require_exact_packaged_filenames(self):
        directory = b"\x0b\0\0\0L_Hub.umap\0\x0f\0\0\0Old_L_Run.umap\0"
        errors = gen_paths.validate_maps({"hub": "L_Hub", "run": "L_Run", "intro": "L_Start"}, directory)
        self.assertEqual(errors, ["maps.intro: missing L_Start.umap", "maps.run: missing L_Run.umap"])

    def test_missing_and_ambiguous_entries_are_errors(self):
        spec = {
            "classes": {"twin": "Twin", "gone": "NG_Gone"},
            "functions": {"not_a_function": "NG_PlayerState:Nope"},
        }
        _, errors = gen_paths.resolve(spec, self.index)
        self.assertIn("classes.gone: no class named NG_Gone", errors)
        self.assertIn("functions.not_a_function: no function named NG_PlayerState:Nope", errors)
        self.assertTrue(any(error.startswith("classes.twin: Twin is ambiguous") for error in errors))

    def test_a_function_name_is_not_accepted_as_a_class(self):
        _, errors = gen_paths.resolve({"classes": {"wrong": "NG_PlayerState:EquipItem"}}, self.index)
        self.assertEqual(errors, ["classes.wrong: no class named NG_PlayerState:EquipItem"])

    def test_render_records_the_spec_hash_and_check_matches_it(self):
        resolved, _ = gen_paths.resolve({"classes": {"player_state": "NG_PlayerState"}}, self.index)
        text = gen_paths.render(resolved, self.dump.name)
        self.assertIn("-- spec sha256: " + gen_paths.spec_hash(), text)
        self.assertIn('player_state = "/Script/NinjaGarden.NG_PlayerState",', text)


if __name__ == "__main__":
    sys.exit(unittest.main())
