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

    def test_appends_code_with_labels_imports_and_a_local(self):
        pointer = {
            "$type": "UAssetAPI.Kismet.Bytecode.KismetPropertyPointer, UAssetAPI",
            "New": {"Path": ["Old"], "ResolvedOwner": 2},
        }
        asset = {
            "NameMap": ["Graph", "Old", "/Script/Engine", "Library"],
            "NamesReferencedFromExportDataCount": 2,
            "Imports": [
                {
                    "ObjectName": "/Script/Engine",
                    "ClassPackage": "/Script/CoreUObject",
                    "ClassName": "Package",
                    "OuterIndex": 0,
                },
                {
                    "ObjectName": "Library",
                    "ClassPackage": "/Script/CoreUObject",
                    "ClassName": "Class",
                    "OuterIndex": -1,
                },
            ],
            "Exports": [
                {"ObjectName": "Data", "ScriptBytecode": None},
                {
                    "ObjectName": "Graph",
                    "LoadedProperties": [
                        {
                            "$type": "UAssetAPI.FieldTypes.FGenericProperty, UAssetAPI",
                            "Name": "Old",
                            "SerializedType": "TextProperty",
                            "ElementSize": 16,
                            "PropertyFlags": "CPF_ConstParm",
                        }
                    ],
                    "ScriptBytecode": [
                        {"$type": "First", "Variable": pointer},
                        {"$type": edit_bytecode.END_OF_SCRIPT},
                    ],
                },
            ],
        }
        (self.root / "asset.json").write_text(json.dumps(asset))
        (self.root / "asset.offsets").write_text("OFFSETS Graph 0 10\n")
        code_path = self.root / "out.json"
        (self.root / "edits.py").write_text(
            """
def edit(blueprint):
    key = blueprint.local("Graph", "Key", "StrProperty", 16)
    convert = blueprint.function("/Script/Engine", "Library", "Convert")
    assert convert == blueprint.function("/Script/Engine", "Library", "Convert")
    table = blueprint.asset("/Game/Mods/M/Table", "/Script/Engine", "StringTable", "Table")
    blueprint.append("Graph", [
        start := Label(),
        let(key, expression("EX_CallMath", StackNode=convert, Parameters=[expression("EX_ObjectConst", Value=table)])),
        expression("EX_Jump", CodeOffset=(end := Label())),
        end,
        expression("EX_Jump", CodeOffset=start),
    ])
"""
        )
        edit_bytecode.apply(self.root / "asset.json", self.root / "asset.offsets", self.root / "edits.py", code_path)
        document = json.loads(code_path.read_text())
        graph = document["Exports"][1]
        code = graph["ScriptBytecode"]
        self.assertEqual(
            [entry["$type"].split(".")[-1].split(",")[0] for entry in code],
            ["First", "EX_Let", "EX_Jump", "EX_Jump", "EX_EndOfScript"],
        )
        self.assertEqual(code[1]["Variable"]["Variable"]["New"], {"Path": ["Key"], "ResolvedOwner": 2})
        self.assertEqual(code[2]["CodeOffset"], edit_bytecode.LABEL_BASE + 3)
        self.assertEqual(code[3]["CodeOffset"], edit_bytecode.LABEL_BASE + 1)
        self.assertEqual(
            graph["LoadedProperties"][1],
            {
                "$type": "UAssetAPI.FieldTypes.FGenericProperty, UAssetAPI",
                "Name": "Key",
                "SerializedType": "StrProperty",
                "ElementSize": 16,
                "PropertyFlags": "CPF_None",
            },
        )
        self.assertEqual(document["NameMap"][:4], ["Graph", "Old", "Key", "StrProperty"])
        self.assertEqual(document["NamesReferencedFromExportDataCount"], 4)
        self.assertEqual(
            [entry["ObjectName"] for entry in document["Imports"]],
            ["/Script/Engine", "Library", "Convert", "/Game/Mods/M/Table", "Table"],
        )
        self.assertEqual(code[1]["Expression"]["StackNode"], -3)
        self.assertEqual(document["Imports"][4]["OuterIndex"], -4)
        self.assertIn("Convert", document["NameMap"])

    def test_reads_the_offsets_of_a_function_whose_name_has_spaces(self):
        (self.root / "spaced.offsets").write_text("OFFSETS Update Concepts Visibility 0 20\nOFFSETS Graph 0\n")
        offsets = edit_bytecode.read_offsets(self.root / "spaced.offsets")
        self.assertEqual(offsets, {"Update Concepts Visibility": [0, 20], "Graph": [0]})

    def test_a_wrong_offset_an_unknown_function_and_no_edits_stop_it(self):
        for edits, message in (
            ('def edit(blueprint):\n    blueprint.replace("Graph", 11, [])\n', "no expression at offset 11"),
            ('def edit(blueprint):\n    blueprint.at("Missing", 0)\n', "no function named Missing"),
            ("def edit(blueprint):\n    pass\n", "made no edits"),
        ):
            with self.assertRaises(SystemExit) as stopped:
                self.apply(edits)
            self.assertIn(message, str(stopped.exception))

    def test_verify_accepts_kept_offsets_and_rejects_a_moved_one(self):
        (self.root / "kept.offsets").write_text("OFFSETS Graph 0 10 15 24\n")
        edit_bytecode.verify(self.root / "asset.offsets", self.root / "kept.offsets")
        (self.root / "moved.offsets").write_text("OFFSETS Graph 0 10 15\n")
        with self.assertRaises(SystemExit) as stopped:
            edit_bytecode.verify(self.root / "asset.offsets", self.root / "moved.offsets")
        self.assertIn("no expression at offset 24 after the edit", str(stopped.exception))
        (self.root / "gone.offsets").write_text("")
        with self.assertRaises(SystemExit) as stopped:
            edit_bytecode.verify(self.root / "asset.offsets", self.root / "gone.offsets")
        self.assertIn("did not decode", str(stopped.exception))


if __name__ == "__main__":
    unittest.main()
