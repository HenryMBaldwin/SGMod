"""Prints decoded Blueprint bytecode from kismet-analyzer JSON as compact pseudo-code."""
import json, re, sys
d = json.load(open(sys.argv[1])); offsets_file = sys.argv[2]; wanted = sys.argv[3:]
OFFSETS = {}
for line in open(offsets_file):
    if line.startswith("OFFSETS "):
        name, numbers = re.match(r"OFFSETS (.*?)((?: \d+)*)$", line.rstrip("\n")).groups()
        OFFSETS[name] = [int(x) for x in numbers.split()]
FROM = int(wanted.pop(0)) if wanted and wanted[0].isdigit() else None
COUNT = int(wanted.pop(0)) if wanted and wanted[0].isdigit() else 40
imports, exports = d["Imports"], d["Exports"]
def ref(i):
    if isinstance(i, dict): i = i.get("Index", i)
    if not isinstance(i, int): return str(i)
    if i < 0: return imports[-i - 1]["ObjectName"]
    if i > 0: return exports[i - 1]["ObjectName"]
    return "null"
def path(p):
    if not isinstance(p, dict): return str(p)
    new = p.get("New") or p
    names = (new.get("Path") or [])
    return ".".join(names) if names else ref(p.get("Old", 0))
def show(e):
    if e is None: return "none"
    if not isinstance(e, dict): return json.dumps(e)
    t = e.get("$type", "").split(".")[-1].split(",")[0].replace("EX_", "")
    g = e.get
    if t in ("LocalVariable", "InstanceVariable", "LocalOutVariable", "DefaultVariable", "ClassSparseDataVariable"): return path(g("Variable"))
    if t in ("Let", "LetObj", "LetBool", "LetDelegate", "LetWeakObjPtr", "LetMulticastDelegate"): return f"{show(g('VariableExpression') or g('Variable'))} = {show(g('AssignmentExpression') or g('Expression'))}"
    if t == "LetValueOnPersistentFrame": return f"frame.{path(g('DestinationProperty'))} = {show(g('AssignmentExpression'))}"
    if t in ("FinalFunction", "LocalFinalFunction", "CallMath", "VirtualFunction", "LocalVirtualFunction"):
        name = g("VirtualFunctionName") or ref(g("StackNode"))
        if isinstance(name, dict): name = name.get("Value", name)
        return f"{name}({', '.join(show(p) for p in g('Parameters') or [])})"
    if t in ("Context", "Context_FailSilent", "ClassContext"): return f"{show(g('ObjectExpression'))}.{show(g('ContextExpression'))}"
    if t == "StructMemberContext": return f"{show(g('StructExpression'))}.{path(g('StructMemberExpression'))}"
    if t == "JumpIfNot": return f"if not {show(g('BooleanExpression'))} goto {g('CodeOffset')}"
    if t == "Jump": return f"goto {g('CodeOffset')}"
    if t == "PushExecutionFlow": return f"push {g('PushingAddress')}"
    if t == "PopExecutionFlow": return "pop"
    if t == "PopExecutionFlowIfNot": return f"if not {show(g('BooleanExpression'))} pop"
    if t == "ComputedJump": return f"goto computed {show(g('CodeOffsetExpression'))}"
    if t == "Return": return f"return {show(g('ReturnExpression'))}"
    if t in ("ObjectConst",): return ref(g("Value"))
    if t in ("NameConst", "StringConst", "UnicodeStringConst", "IntConst", "FloatConst", "DoubleConst", "ByteConst", "Int64Const"): 
        v = g("Value"); return json.dumps(v.get("Value", v) if isinstance(v, dict) else v)
    if t in ("True", "False", "Self", "NoObject", "Nothing", "EndOfScript", "IntZero", "IntOne", "NoInterface"): return t.lower()
    if t == "StructConst": return f"{ref(g('Struct'))}{{{', '.join(show(v) for v in g('Value') or [])}}}"
    if t in ("SetArray", "ArrayConst"): return f"{show(g('AssigningProperty')) if g('AssigningProperty') else 'array'} = [{', '.join(show(v) for v in g('Elements') or [])}]"
    if t in ("DynamicCast", "ObjToInterfaceCast", "CrossInterfaceCast", "InterfaceToObjCast", "MetaCast"): return f"cast<{ref(g('ClassPtr'))}>({show(g('TargetExpression') or g('Target'))})"
    if t in ("PrimitiveCast", "Cast"): return f"{show(g('Target'))}"
    if t == "SwitchValue": return f"switch({show(g('IndexTerm'))}: {', '.join(show(c.get('CaseIndexValueTerm'))+'=>'+show(c.get('CaseTerm')) for c in g('Cases') or [])}; default {show(g('DefaultTerm'))})"
    if t == "BindDelegate": return f"bind {g('FunctionName')} on {show(g('ObjectTerm'))} to {show(g('Delegate'))}"
    if t == "TextConst":
        text = g("Value") or {}
        parts = [show(text[k]) for k in ("StringTableId", "StringTableKey", "LocalizedNamespace", "LocalizedKey", "LocalizedSource", "InvariantLiteralString", "LiteralString") if text.get(k)]
        return f"text {text.get('TextLiteralType')}({', '.join(parts)})"
    if t == "ArrayGetByRef": return f"{show(g('ArrayVariable'))}[{show(g('ArrayIndex'))}]"
    rest = {k: v for k, v in e.items() if k not in ("$type", "Token", "Inst", "RawValue")}
    return f"{t}({', '.join(k + '=' + (show(v) if isinstance(v, dict) else json.dumps(v)[:60]) for k, v in rest.items())})"
for e in exports:
    if e.get("ScriptBytecode") and (not wanted or e["ObjectName"] in wanted):
        print("==", e["ObjectName"])
        offsets = OFFSETS.get(e["ObjectName"], [])
        shown = 0
        for index, expression in enumerate(e["ScriptBytecode"]):
            offset = offsets[index] if index < len(offsets) else -1
            if FROM is not None and (offset < FROM or shown >= COUNT):
                continue
            shown += 1
            print(f"  {offset:5d} {show(expression)[:330]}")
