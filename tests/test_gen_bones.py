import importlib.util
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen_bones", REPO / "tools" / "gen_bones.py")
gen_bones = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen_bones)


class GenBonesTest(unittest.TestCase):
    def test_renders_bones_in_skeleton_order_with_parents(self):
        with tempfile.TemporaryDirectory() as folder:
            capture = Path(folder) / "player_bones.tsv"
            capture.write_text("index\tbone\tparent\n1\tpelvis\tRoot\n0\tRoot\tNone\n2\tHead\tpelvis\n")
            bones = gen_bones.read_bones(capture)
        self.assertEqual(bones, [("root", "none"), ("pelvis", "root"), ("head", "pelvis")])
        rendered = gen_bones.render(bones, b"capture")
        self.assertIn('---| "head"', rendered)
        self.assertIn('{ name = "root", parent = nil },', rendered)
        self.assertIn('{ name = "head", parent = "pelvis" },', rendered)


if __name__ == "__main__":
    unittest.main()
