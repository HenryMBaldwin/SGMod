"""Applies an edit script to a decoded Blueprint, or checks that an edited asset kept its code offsets.

    edit_bytecode.py apply  ASSET.json ASSET.offsets EDITS.py OUT.json
    edit_bytecode.py verify ASSET.offsets EDITED.offsets

EDITS.py defines edit(blueprint) and may use expression(), let() and Label().

blueprint.replace(function, offset, expressions) swaps the expression at a byte offset for the given ones, which must
take the same space in memory so that no other offset moves. blueprint.append(function, items) adds expressions after
the function's last one, where only a jump reaches them. A Label() among the items marks the expression after it, and a
jump's CodeOffset may be that label. blueprint.function(package, class, name) and blueprint.asset(package, class
package, class, name) return the import to use as a StackNode or an object constant, adding it when the asset lacks it.
blueprint.local(function, name, type, size) adds a local variable and returns the expression that names it, and
let(variable, value) assigns to one. Pass a call's result to a reference parameter through a local, as compiled
Blueprints do: the engine reads such a parameter from the last variable an expression touched.
"""

import copy
import importlib.util
import json
import re
import sys

PREFIX = "UAssetAPI.Kismet.Bytecode.Expressions."
# kismet-analyzer's from-json turns a jump to LABEL_BASE + n into the offset of the function's nth expression.
LABEL_BASE = 0xF0000000
END_OF_SCRIPT = PREFIX + "EX_EndOfScript, UAssetAPI"
CORE_PACKAGE = "/Script/CoreUObject"
GENERIC_PROPERTY = {
    "$type": "UAssetAPI.FieldTypes.FGenericProperty, UAssetAPI",
    "ArrayDim": "TArray",
    "PropertyFlags": "CPF_None",
    "RepIndex": 0,
    "RepNotifyFunc": "None",
    "BlueprintReplicationCondition": "COND_None",
    "RawValue": None,
    "Flags": "RF_NoFlags",
    "MetaDataMap": None,
}


def expression(kind, **fields):
    """An expression of a kismet-analyzer type, such as expression("EX_Jump", CodeOffset=1075)."""
    return {"$type": f"{PREFIX}{kind}, UAssetAPI", **fields}


def let(variable, value):
    """The assignment of an expression's value to a variable from blueprint.local."""
    return expression(
        "EX_Let", Value=copy.deepcopy(variable["Variable"]), Variable=copy.deepcopy(variable), Expression=value
    )


class Label:
    """A place in appended code for a jump to name."""


def read_offsets(path):
    offsets = {}
    for line in open(path):
        if line.startswith("OFFSETS "):
            name, numbers = re.match(r"OFFSETS (.*?)((?: \d+)*)$", line.rstrip("\n")).groups()
            offsets[name] = [int(number) for number in numbers.split()]
    return offsets


def resolve_labels(value, places):
    if isinstance(value, Label):
        if value not in places:
            raise SystemExit("a jump names a label that no appended code holds")
        return LABEL_BASE + places[value]
    if isinstance(value, dict):
        return {key: resolve_labels(item, places) for key, item in value.items()}
    if isinstance(value, list):
        return [resolve_labels(item, places) for item in value]
    return value


class Blueprint:
    def __init__(self, document, offsets):
        self.document = document
        self.offsets = offsets
        self.replaced = []
        self.appended = {}

    def export(self, function):
        for export in self.document["Exports"]:
            if export["ObjectName"] == function and export.get("ScriptBytecode") is not None:
                return export
        raise SystemExit(f"no function named {function} with decoded code")

    def code(self, function):
        return self.export(function)["ScriptBytecode"]

    def at(self, function, offset):
        """The expression at a byte offset of a function."""
        return self.code(function)[self.index(function, offset)]

    def index(self, function, offset):
        try:
            return self.offsets[function].index(offset)
        except (KeyError, ValueError):
            raise SystemExit(f"{function} has no expression at offset {offset}")

    def replace(self, function, offset, expressions):
        self.replaced.append((function, self.index(function, offset), list(expressions)))

    def append(self, function, items):
        self.appended.setdefault(function, []).extend(items)

    def find_import(self, name, class_name, outer):
        for position, entry in enumerate(self.document["Imports"]):
            if (entry["ObjectName"], entry["ClassName"], entry["OuterIndex"]) == (name, class_name, outer):
                return -(position + 1)
        return None

    def add_import(self, name, class_package, class_name, outer):
        found = self.find_import(name, class_name, outer)
        if found is not None:
            return found
        names = self.document["NameMap"]
        for used in (name, class_package, class_name):
            if used not in names:
                names.append(used)
        template = dict(self.document["Imports"][0])
        template.update(ObjectName=name, ClassPackage=class_package, ClassName=class_name, OuterIndex=outer)
        self.document["Imports"].append(template)
        return -len(self.document["Imports"])

    def package(self, path):
        return self.add_import(path, CORE_PACKAGE, "Package", 0)

    def native_class(self, package, name):
        """The import of a native class, such as native_class("/Script/Engine", "Actor")."""
        return self.add_import(name, CORE_PACKAGE, "Class", self.package(package))

    def function(self, package, class_name, name):
        """The import of a native class's function, such as function("/Script/Engine", "KismetTextLibrary", "TextIsEmpty")."""
        owner = self.native_class(package, class_name)
        # retoc writes a function's import with the class Object, and the game's own imports read the same.
        return self.add_import(name, CORE_PACKAGE, "Object", owner)

    def asset(self, package, class_package, class_name, name):
        """The import of an asset, such as asset("/Game/Mods/M/Table", "/Script/Engine", "StringTable", "Table")."""
        return self.add_import(name, class_package, class_name, self.package(package))

    def local(self, function, name, type_name, size):
        """A new local variable of a type with no settings of its own, such as local(f, "Key", "StrProperty", 16)."""
        properties = self.export(function)["LoadedProperties"]
        if any(entry["Name"] == name for entry in properties):
            raise SystemExit(f"{function} already has a local named {name}")
        added = dict(GENERIC_PROPERTY, Name=name, SerializedType=type_name, ElementSize=size)
        properties.append(added)
        self.export_name(name)
        self.export_name(type_name)
        owner = self.document["Exports"].index(self.export(function)) + 1
        pointer = copy.deepcopy(self.find_pointer(function))
        pointer["New"].update(Path=[name], ResolvedOwner=owner)
        return expression("EX_LocalVariable", Variable=pointer)

    def export_name(self, name):
        """Puts a name that code or a property uses among the names the game loads for the asset's exports."""
        names = self.document["NameMap"]
        count = self.document["NamesReferencedFromExportDataCount"]
        if name in names[:count]:
            return
        if name in names:
            names.remove(name)
        names.insert(count, name)
        self.document["NamesReferencedFromExportDataCount"] = count + 1

    def find_pointer(self, function):
        def search(value):
            if isinstance(value, dict):
                if value.get("$type", "").endswith("KismetPropertyPointer, UAssetAPI"):
                    return value
                value = list(value.values())
            if isinstance(value, list):
                for item in value:
                    found = search(item)
                    if found:
                        return found

        return search(self.code(function))

    def apply(self):
        # Later indices first, so earlier ones stay valid.
        for function, index, expressions in sorted(self.replaced, key=lambda edit: -edit[1]):
            self.code(function)[index : index + 1] = expressions
        for function, items in self.appended.items():
            code = self.code(function)
            if code[-1]["$type"] != END_OF_SCRIPT:
                raise SystemExit(f"{function} does not end with EX_EndOfScript")
            places = {}
            added = []
            for item in items:
                if isinstance(item, Label):
                    places[item] = len(code) - 1 + len(added)
                else:
                    added.append(item)
            code[-1:-1] = added
            self.export(function)["ScriptBytecode"] = resolve_labels(code, places)


def apply(asset_path, offsets_path, edits_path, out_path):
    spec = importlib.util.spec_from_file_location("edits", edits_path)
    edits = importlib.util.module_from_spec(spec)
    edits.expression = expression
    edits.Label = Label
    edits.let = let
    spec.loader.exec_module(edits)
    blueprint = Blueprint(json.load(open(asset_path)), read_offsets(offsets_path))
    edits.edit(blueprint)
    count = len(blueprint.replaced) + len(blueprint.appended)
    if count == 0:
        raise SystemExit(f"{edits_path} made no edits")
    blueprint.apply()
    json.dump(blueprint.document, open(out_path, "w"))
    print(f"{count} edits")


def verify(before_path, after_path):
    before, after = read_offsets(before_path), read_offsets(after_path)
    for function, offsets in before.items():
        edited = after.get(function)
        if edited is None:
            raise SystemExit(f"{function} did not decode after the edit")
        moved = sorted(set(offsets) - set(edited))
        if moved:
            raise SystemExit(
                f"{function} has no expression at offset {moved[0]} after the edit: "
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
