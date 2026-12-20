import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("edit_bytecode", REPO / "tools" / "blueprints" / "edit_bytecode.py")
edit_bytecode = importlib.util.module_from_spec(spec)
spec.loader.exec_module(edit_bytecode)

ASSET = {
    "Exports": [
        {"ObjectName": "Data", "ScriptBytecode": None},
        {
            "ObjectName": "Graph",
            "ScriptBytecode": [{"VirtualFunctionName": "First"}, {"VirtualFunctionName": "Destroy"}, {"End": True}],
        },
    ]
}
OFFSETS = "OFFSETS Graph 0 10 24\n"
EDITS = """
def edit(blueprint):
    assert blueprint.at("Graph", 10)["VirtualFunctionName"] == "Destroy"
    blueprint.replace("Graph", 10, [expression("EX_Jump", CodeOffset=0), expression("EX_Nothing")])
"""


class EditBytecodeTest(unittest.TestCase):
    def setUp(self):
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)
        (self.root / "asset.json").write_text(json.dumps(ASSET))
        (self.root / "asset.offsets").write_text(OFFSETS)

    def tearDown(self):
        self.folder.cleanup()

    def apply(self, edits):
        (self.root / "edits.py").write_text(edits)
        edit_bytecode.apply(
            self.root / "asset.json", self.root / "asset.offsets", self.root / "edits.py", self.root / "out.json"
        )
        return json.loads((self.root / "out.json").read_text())["Exports"][1]["ScriptBytecode"]

    def test_replaces_the_expression_at_an_offset(self):
        code = self.apply(EDITS)
        self.assertEqual(code[0], {"VirtualFunctionName": "First"})
        self.assertEqual(code[1]["$type"], "UAssetAPI.Kismet.Bytecode.Expressions.EX_Jump, UAssetAPI")
        self.assertEqual(code[1]["CodeOffset"], 0)
        self.assertEqual(code[2]["$type"], "UAssetAPI.Kismet.Bytecode.Expressions.EX_Nothing, UAssetAPI")
        self.assertEqual(code[3], {"End": True})

    def test_a_wrong_offset_an_unknown_function_and_no_edits_stop_it(self):
        for edits, message in (
            ('def edit(blueprint):\n    blueprint.replace("Graph", 11, [])\n', "no expression at offset 11"),
            ('def edit(blueprint):\n    blueprint.at("Missing", 0)\n', "no function named Missing"),
            ("def edit(blueprint):\n    pass\n", "made no edits"),
        ):
            with self.assertRaises(SystemExit) as stopped:
                self.apply(edits)
            self.assertIn(message, str(stopped.exception))

    def test_verify_accepts_kept_offsets_and_rejects_a_moved_end(self):
        (self.root / "kept.offsets").write_text("OFFSETS Graph 0 10 15 24\n")
        edit_bytecode.verify(self.root / "asset.offsets", self.root / "kept.offsets")
        (self.root / "moved.offsets").write_text("OFFSETS Graph 0 10 15\n")
        with self.assertRaises(SystemExit) as stopped:
            edit_bytecode.verify(self.root / "asset.offsets", self.root / "moved.offsets")
        self.assertIn("ends at offset 15 after the edit, not 24", str(stopped.exception))
        (self.root / "gone.offsets").write_text("")
        with self.assertRaises(SystemExit) as stopped:
            edit_bytecode.verify(self.root / "asset.offsets", self.root / "gone.offsets")
        self.assertIn("did not decode", str(stopped.exception))


if __name__ == "__main__":
    unittest.main()
