import importlib.util
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen", REPO / "tools" / "gen_blueprint_standins.py")
gen = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen)

CHEST = "/Game/Chests/BP_Chest.BP_Chest_C"
DUMP = f"""
[00000000000000A0] Class /Script/Engine.Actor [n: 1] [c: 01] [or: 02] [sps: 0000000000000000]
[00000000000000A1] Class /Script/Engine.BoxComponent [n: 1] [c: 01] [or: 02] [sps: 00000000000000A0]
[00000000000000A2] ScriptStruct /Script/CoreUObject.Vector [n: 1] [c: 01] [or: 02] [sps: 0000000000000000]
[00000000000000A3] Enum /Script/Engine.ECollisionChannel [n: 1] [c: 01] [or: 02]
[00000000000000A4] UserDefinedStruct /Game/Structs/Loot.Loot [n: 1] [c: 01] [or: 02]
[00000000000000B0] BlueprintGeneratedClass {CHEST} [n: 1] [c: 01] [or: 02] [sps: 00000000000000A0]
[00000000000000B1] BlueprintGeneratedClass /Game/Chests/BP_Gold.BP_Gold_C [n: 1] [c: 01] [or: 02] [sps: 00000000000000B0]
[00000000000000B2] BlueprintGeneratedClass /Game/Chests/BP_Loot.BP_Loot_C [n: 1] [c: 01] [or: 02] [sps: 00000000000000A0]
[00000000000000B3] BlueprintGeneratedClass /Game/Chests/BP_Rare.BP_Rare_C [n: 1] [c: 01] [or: 02] [sps: 00000000000000B2]
[00000000000000C0] StructProperty {CHEST}:UberGraphFrame [o: 2B8] [n: 1] [c: 01] [owr: 02] [ss: 00000000000000FF]
[00000000000000C1] ObjectProperty {CHEST}:Collider [o: 2C0] [n: 1] [c: 01] [owr: 02] [pc: 00000000000000A1]
[00000000000000C2] BoolProperty {CHEST}:Is Open [o: 2C8] [n: 1] [c: 01] [owr: 02]
[00000000000000C3] StructProperty {CHEST}:Spot [o: 2D0] [n: 1] [c: 01] [owr: 02] [ss: 00000000000000A2]
[00000000000000C4] ObjectProperty {CHEST}:Opener [o: 2E8] [n: 1] [c: 01] [owr: 02] [pc: 00000000000000B1]
[00000000000000C5] ArrayProperty {CHEST}:Seen [o: 2F0] [n: 1] [c: 01] [owr: 02] [ai: 00000000000000C6]
[00000000000000C6] EnumProperty Seen.{CHEST}:Seen [o: 0] [n: 1] [c: 01] [owr: 00000000000000C5] [em: 00000000000000A3]
[00000000000000C7] MapProperty {CHEST}:Hits [o: 300] [n: 1] [c: 01] [owr: 02] [kp: 00000000000000C8] [vp: 00000000000000C9]
[00000000000000C8] ObjectProperty Hits.{CHEST}:Hits [o: 0] [n: 1] [c: 01] [owr: 00000000000000C7] [pc: 00000000000000A0]
DoubleProperty Hits.{CHEST}:Hits_Value
[00000000000000CA] MulticastInlineDelegateProperty {CHEST}:OnOpened [o: 350] [n: 1] [c: 01] [owr: 02] [df: 0000000000000001]
[00000000000000CB] BoolProperty {CHEST}:Open:Fast [o: 0] [n: 1] [c: 01] [owr: 02]
[00000000000000D0] BoxComponent {CHEST}:Collider_GEN_VARIABLE [n: 1] [c: 00000000000000A1] [or: 02]
[00000000000000D1] StructProperty /Game/Chests/BP_Loot.BP_Loot_C:Loot [o: 2B8] [n: 1] [c: 01] [owr: 02] [ss: 00000000000000A4]
"""


class GenBlueprintStandinsTest(unittest.TestCase):
    def layouts(self):
        with tempfile.TemporaryDirectory() as folder:
            dump = Path(folder) / "dump.txt"
            dump.write_text(DUMP)
            return gen.Layouts(dump).all()

    def test_a_layout_lists_the_parent_components_and_variables_in_order(self):
        layouts, _ = self.layouts()
        chest = layouts[CHEST]
        self.assertEqual(chest["parent"], "/Script/Engine.Actor")
        self.assertTrue(chest["event_graph"])
        self.assertEqual(chest["components"], [{"name": "Collider", "class": "/Script/Engine.BoxComponent"}])
        self.assertEqual(
            chest["variables"],
            [
                {"name": "Is Open", "type": "bool"},
                {"name": "Spot", "type": "struct", "struct": "/Script/CoreUObject.Vector"},
                {"name": "Opener", "type": "object", "class": "/Script/Engine.Actor"},
                {"name": "Seen", "type": "array", "inner": {"type": "enum", "enum": "/Script/Engine.ECollisionChannel"}},
                {
                    "name": "Hits",
                    "type": "map",
                    "key": {"type": "object", "class": "/Script/Engine.Actor"},
                    "value": {"type": "double"},
                },
                {"name": "OnOpened", "type": "dispatcher"},
            ],
        )

    def test_a_child_keeps_its_blueprint_parent(self):
        layouts, _ = self.layouts()
        gold = layouts["/Game/Chests/BP_Gold.BP_Gold_C"]
        self.assertEqual((gold["parent"], gold["variables"], gold["event_graph"]), (CHEST, [], False))

    def test_a_class_with_one_of_the_game_s_structs_is_left_out_with_its_children(self):
        layouts, skipped = self.layouts()
        self.assertNotIn("/Game/Chests/BP_Loot.BP_Loot_C", layouts)
        self.assertIn("the struct /Game/Structs/Loot.Loot", skipped["/Game/Chests/BP_Loot.BP_Loot_C"])
        self.assertIn("its parent", skipped["/Game/Chests/BP_Rare.BP_Rare_C"])


if __name__ == "__main__":
    unittest.main()
