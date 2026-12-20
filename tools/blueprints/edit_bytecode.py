"""Applies an edit script to a decoded Blueprint, or checks that an edited asset kept its code offsets.

    edit_bytecode.py apply  ASSET.json ASSET.offsets EDITS.py OUT.json
    edit_bytecode.py verify ASSET.offsets EDITED.offsets

EDITS.py defines edit(blueprint). blueprint.replace(function, offset, expressions) swaps the expression at a
byte offset for the given ones, which must take the same space in memory so that no other offset moves.
"""

import importlib.util
import json
import sys

PREFIX = "UAssetAPI.Kismet.Bytecode.Expressions."


def expression(kind, **fields):
    """An expression of a kismet-analyzer type, such as expression("EX_Jump", CodeOffset=1075)."""
    return {"$type": f"{PREFIX}{kind}, UAssetAPI", **fields}


def read_offsets(path):
    offsets = {}
    for line in open(path):
        if line.startswith("OFFSETS "):
            parts = line.split()
            offsets[parts[1]] = [int(part) for part in parts[2:]]
    return offsets


class Blueprint:
    def __init__(self, document, offsets):
        self.document = document
        self.offsets = offsets
        self.edits = []

    def code(self, function):
        for export in self.document["Exports"]:
            if export["ObjectName"] == function and export.get("ScriptBytecode") is not None:
                return export["ScriptBytecode"]
        raise SystemExit(f"no function named {function} with decoded code")

    def at(self, function, offset):
        """The expression at a byte offset of a function."""
        return self.code(function)[self.index(function, offset)]

    def index(self, function, offset):
        try:
            return self.offsets[function].index(offset)
        except (KeyError, ValueError):
            raise SystemExit(f"{function} has no expression at offset {offset}")

    def replace(self, function, offset, expressions):
        self.edits.append((function, self.index(function, offset), list(expressions)))

    def apply(self):
        # Later indices first, so earlier ones stay valid.
        for function, index, expressions in sorted(self.edits, key=lambda edit: -edit[1]):
            self.code(function)[index : index + 1] = expressions


def apply(asset_path, offsets_path, edits_path, out_path):
    spec = importlib.util.spec_from_file_location("edits", edits_path)
    edits = importlib.util.module_from_spec(spec)
    edits.expression = expression
    spec.loader.exec_module(edits)
    blueprint = Blueprint(json.load(open(asset_path)), read_offsets(offsets_path))
    edits.edit(blueprint)
    if not blueprint.edits:
        raise SystemExit(f"{edits_path} made no edits")
    blueprint.apply()
    json.dump(blueprint.document, open(out_path, "w"))
    print(f"{len(blueprint.edits)} edits")


def verify(before_path, after_path):
    before, after = read_offsets(before_path), read_offsets(after_path)
    for function, offsets in before.items():
        edited = after.get(function)
        if edited is None:
            raise SystemExit(f"{function} did not decode after the edit")
        if edited[-1] != offsets[-1]:
            raise SystemExit(
                f"{function} ends at offset {edited[-1]} after the edit, not {offsets[-1]}: "
                "the new expressions do not take the space of the old ones"
            )
    print("offsets kept")


if __name__ == "__main__":
    if len(sys.argv) == 6 and sys.argv[1] == "apply":
        apply(*sys.argv[2:])
    elif len(sys.argv) == 4 and sys.argv[1] == "verify":
        verify(*sys.argv[2:])
    else:
        raise SystemExit(__doc__)
