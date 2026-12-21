"""Writes the decoded GE_Seed_BasicCrit under a new package and class name with literal modifiers.

Usage: make_effect.py DECODED.json OUT.json PACKAGE NAME ATTRIBUTE:OPERATION:VALUE...

DECODED.json comes from tools/blueprints/read.sh GE_Seed_BasicCrit. kismet-analyzer's from-json turns
OUT.json into the asset and retoc to-zen packs it, as tools/blueprints/write.sh does. OPERATION is
Additive, Multiplicitive, MultiplyCompound, Override or AddFinal.
"""
import json, sys

import copy

source, out, package, name = sys.argv[1:5]
modifiers = [spec.split(":") for spec in sys.argv[5:]]
text = open(source).read()
old_package = "/Game/GameplayAbilitySystem/Seeds/BasicCrit/GE_Seed_BasicCrit"
text = text.replace(old_package, package).replace("GE_Seed_BasicCrit", name)
d = json.loads(text)

# Drop the curve table and its package from the imports.
drop = [i for i, imp in enumerate(d["Imports"]) if "CT_Seed_BasicCrit" in imp["ObjectName"]]
old_to_new = {}
kept = []
for i, imp in enumerate(d["Imports"]):
    if i in drop:
        old_to_new[-i - 1] = 0
    else:
        kept.append(imp)
        old_to_new[-i - 1] = -len(kept)
d["Imports"] = kept
INDEX_KEYS = {"OuterIndex", "ClassIndex", "SuperIndex", "TemplateIndex", "ClassWithin", "SuperStruct", "ResolvedOwner"}
LIST_KEYS = {"SerializationBeforeSerializationDependencies", "CreateBeforeSerializationDependencies",
             "SerializationBeforeCreateDependencies", "CreateBeforeCreateDependencies"}
def walk(o):
    if isinstance(o, dict):
        for k, v in o.items():
            if k in INDEX_KEYS and isinstance(v, int) and v < 0:
                o[k] = old_to_new[v]
            elif k in LIST_KEYS:
                o[k] = [old_to_new.get(x, x) for x in v if old_to_new.get(x, x) != 0]
            elif k == "Value" and o.get("$type", "").startswith("UAssetAPI.PropertyTypes.Objects.ObjectPropertyData") and isinstance(v, int) and v < 0:
                o[k] = old_to_new[v]
            else:
                walk(v)
    elif isinstance(o, list):
        for v in o:
            walk(v)
walk(d)
d["NameMap"] = [n for n in d["NameMap"] if "CT_Seed_BasicCrit" not in n and n != "CurveTable"]
def field(struct, key):
    return next(p for p in struct["Value"] if p["Name"] == key)


array = d["Exports"][1]["Data"][0]
template = array["Value"][0]
array["Value"] = []
for index, (attribute, operation, value) in enumerate(modifiers):
    if attribute not in d["NameMap"]:
        # The loader accepts a name in export data only among the first NamesReferencedFromExportDataCount.
        d["NameMap"].insert(0, attribute)
        d["NamesReferencedFromExportDataCount"] += 1
    modifier = copy.deepcopy(template)
    modifier["Name"] = str(index)
    attr = field(modifier, "Attribute")
    field(attr, "AttributeName")["Value"] = attribute
    field(attr, "Attribute")["Value"]["Path"] = [attribute]
    op = field(modifier, "ModifierOp")
    op["Value"] = operation
    op["IsZero"] = operation == "Additive"
    scalable = field(field(modifier, "ModifierMagnitude"), "ScalableFloatMagnitude")
    field(scalable, "Value")["Value"] = float(value)
    curve = field(scalable, "Curve")
    for key in ("CurveTable", "RowName"):
        field(curve, key)["Value"] = 0 if key == "CurveTable" else None
        field(curve, key)["IsZero"] = True
    array["Value"].append(modifier)
d["Generations"][0]["NameCount"] = len(d["NameMap"])
json.dump(d, open(out, "w"))
