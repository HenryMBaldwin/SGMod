#!/usr/bin/env python3
"""Writes the layout of each of the game's Blueprint classes, from a UE4SS object dump, for the ModKit to build stand-ins from.

Usage: gen_blueprint_standins.py [--dump <UE4SS_ObjectDump.txt>] [--check]

A layout is the class's parent, its components and its variables in the order the game stores them.
"""

import argparse
import json
import pathlib
import re
import sys

REPO = pathlib.Path(__file__).resolve().parent.parent
OUTPUT = REPO / "modkit" / "template" / "Plugins" / "SGModKit" / "Resources" / "blueprints.json"
DEFAULT_DUMP = pathlib.Path.home() / (
    ".steam/steam/steamapps/common/Serpent's Gaze/NinjaGarden/Binaries/Win64/ue4ss/UE4SS_ObjectDump.txt"
)
OBJECT = re.compile(r"^\[([0-9A-F]+)\] (\S+) (.+?)((?: \[\w+: [0-9A-Fa-f]+\])*)\s*$")
INNER = re.compile(r"^(?:\[([0-9A-F]+)\] )?(\S+) ([^/]+)\.(/\S+):(.+?)((?: \[\w+: [0-9A-Fa-f]+\])*)\s*$")
FIELD = re.compile(r"\[(\w+): ([0-9A-Fa-f]+)\]")
SIMPLE = {
    "BoolProperty": "bool",
    "IntProperty": "int",
    "Int64Property": "int64",
    "FloatProperty": "float",
    "DoubleProperty": "double",
    "ByteProperty": "byte",
    "NameProperty": "name",
    "StrProperty": "string",
    "TextProperty": "text",
}
REFERENCES = {
    "ObjectProperty": ("object", "pc"),
    "SoftObjectProperty": ("soft_object", "pc"),
    "ClassProperty": ("class", "mc"),
    "SoftClassProperty": ("soft_class", "mc"),
    "StructProperty": ("struct", "ss"),
    "EnumProperty": ("enum", "em"),
}
GENERATED = "_GEN_VARIABLE"
# The dump's class kinds a layout is written for, and whether the stand-in is a widget Blueprint.
BLUEPRINT_KINDS = {"BlueprintGeneratedClass": False, "WidgetBlueprintGeneratedClass": True}


class Unsupported(Exception):
    pass


def fields(text):
    return {key: value.upper() for key, value in FIELD.findall(text)}


def read(dump):
    """The dump's objects by address, each Blueprint class's property lines in order, and its component templates."""
    objects, properties, inners, components = {}, {}, {}, {}
    with open(dump, encoding="utf-8", errors="replace") as lines:
        for line in lines:
            inner = INNER.match(line)
            if inner and inner.group(2).endswith("Property"):
                address, kind, _, owner, name, tail = inner.groups()
                entry = {"kind": kind, "name": name.strip(), "fields": fields(tail)}
                if address:
                    objects[address] = entry
                inners.setdefault(owner + ":" + name.strip().removesuffix("_Value"), []).append(entry)
                continue
            found = OBJECT.match(line)
            if not found:
                continue
            address, kind, path, tail = found.groups()
            objects[address] = {"kind": kind, "path": path, "fields": fields(tail)}
            if not path.startswith("/Game/") or ":" not in path:
                continue
            owner, _, name = path.partition(":")
            if ":" in name or "." in name:
                continue
            if kind.endswith("Property"):
                properties.setdefault(owner, []).append({"kind": kind, "name": name, "fields": fields(tail), "at": path})
            elif name.endswith(GENERATED):
                components.setdefault(owner, {})[name.removesuffix(GENERATED)] = fields(tail).get("c")
    return objects, properties, inners, components


class Layouts:
    def __init__(self, dump):
        self.objects, self.properties, self.inners, self.components = read(dump)

    def path_at(self, address, what):
        found = self.objects.get(address or "")
        if not found or "path" not in found:
            raise Unsupported(f"no {what}")
        return found

    def native(self, address, what):
        """The path of the class at the address, or of its nearest ancestor that is not a Blueprint's."""
        found = self.path_at(address, what)
        while not found["path"].startswith("/Script/"):
            found = self.path_at(found["fields"].get("sps"), what)
        return found["path"]

    def type_of(self, entry, owner):
        kind = entry["kind"]
        if kind in SIMPLE:
            return {"type": SIMPLE[kind]}
        if kind in REFERENCES:
            name, field = REFERENCES[kind]
            address = entry["fields"].get(field)
            if name in ("struct", "enum"):
                target = self.path_at(address, name)
                if not target["path"].startswith("/Script/"):
                    raise Unsupported(f"the {name} {target['path']} is the game's own")
                return {"type": name, name: target["path"]}
            return {"type": name, "class": self.native(address, "class")}
        if kind == "MulticastInlineDelegateProperty":
            return {"type": "dispatcher"}
        if kind in ("ArrayProperty", "MapProperty"):
            parts = self.inners.get(owner + ":" + entry["name"], [])
            if kind == "ArrayProperty" and len(parts) >= 1:
                return {"type": "array", "inner": self.type_of(parts[0], owner)}
            if kind == "MapProperty" and len(parts) >= 2:
                return {"type": "map", "key": self.type_of(parts[0], owner), "value": self.type_of(parts[1], owner)}
        raise Unsupported(kind)

    def layout(self, address, found):
        owner = found["path"]
        parent = self.path_at(found["fields"].get("sps"), "parent")["path"]
        templates = self.components.get(owner, {})
        layout = {"parent": parent, "event_graph": False, "components": [], "variables": []}
        if BLUEPRINT_KINDS[found["kind"]]:
            layout["widget"] = True
        for entry in self.properties.get(owner, []):
            name = entry["name"]
            if name == "UberGraphFrame":
                layout["event_graph"] = True
            elif name in templates:
                layout["components"].append({"name": name, "class": self.native(templates[name], "component class")})
            else:
                layout["variables"].append({"name": name, **self.type_of(entry, owner)})
        return layout

    def all(self):
        layouts, skipped = {}, {}
        for address, found in self.objects.items():
            if found.get("kind") not in BLUEPRINT_KINDS or not found["path"].startswith("/Game/"):
                continue
            try:
                layouts[found["path"]] = self.layout(address, found)
            except Unsupported as reason:
                skipped[found["path"]] = str(reason)
        # A class is usable only when every Blueprint above it is.
        changed = True
        while changed:
            changed = False
            for path, layout in list(layouts.items()):
                parent = layout["parent"]
                if parent.startswith("/Game/") and parent not in layouts:
                    skipped[path] = "its parent " + parent + " is left out"
                    del layouts[path]
                    changed = True
        return dict(sorted(layouts.items())), skipped


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--dump", type=pathlib.Path, default=DEFAULT_DUMP)
    parser.add_argument("--check", action="store_true", help="exit 1 when the file on disk differs")
    arguments = parser.parse_args()
    layouts, skipped = Layouts(arguments.dump).all()
    text = json.dumps(layouts, separators=(",", ":"), sort_keys=True) + "\n"
    if arguments.check:
        if not OUTPUT.is_file() or OUTPUT.read_text() != text:
            print(f"{OUTPUT.relative_to(REPO)} is out of date; run tools/gen_blueprint_standins.py", file=sys.stderr)
            return 1
        return 0
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text(text)
    reasons = {}
    for reason in skipped.values():
        key = reason.split(" /")[0]
        reasons[key] = reasons.get(key, 0) + 1
    print(f"wrote {OUTPUT.relative_to(REPO)}: {len(layouts)} Blueprints, {len(skipped)} left out")
    for reason, count in sorted(reasons.items(), key=lambda item: -item[1]):
        print(f"  {count} {reason}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
