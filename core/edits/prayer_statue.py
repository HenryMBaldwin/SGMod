"""Gives a deity the game does not know the mesh a string table names for it, or the statue of the game deity another names."""

import copy

TABLE_PACKAGE = "/Game/Mods/SGMod/DeityStatues"
MODEL_TABLE_PACKAGE = "/Game/Mods/SGMod/DeityModels"
# The Heretic's statue: a transform, a mesh component made with it, the component's mesh, and the end of the statue.
PLAIN_TRANSFORM = 1075
PLAIN_COMPONENT = 1174
PLAIN_MESH = 1219
PLAIN_END = 1458
FUNCTION = "ExecuteUbergraph_BP_Prayer_Statue"
FIRST_DEITY_CHECK = 6814
UNKNOWN_DEITY = 7221
AFTER_UNKNOWN_DEITY = 7235
# Where each game deity's statue is built, by the name the table holds.
STATUES = {"Dream": 703, "Heretic": 1075, "Keeper": 1459, "Matriarch": 7236, "Reflection": 1843, "Tree": 2296}
# The jump that follows each deity's check and leads to its statue.
CHECKS = {"Dream": 6866, "Heretic": 6934, "Keeper": 7001, "Matriarch": 7071, "Reflection": 7142, "Tree": 7207}


def edit(blueprint):
    destroy = blueprint.at(FUNCTION, UNKNOWN_DEITY)
    assert destroy["VirtualFunctionName"] == "K2_DestroyActor"
    for name, offset in CHECKS.items():
        assert blueprint.at(FUNCTION, offset)["CodeOffset"] == STATUES[name], name
    deity_tag = blueprint.at(FUNCTION, FIRST_DEITY_CHECK)["AssignmentExpression"]["Parameters"][0]
    assert deity_tag["Variable"]["New"]["Path"] == ["K2Node_CustomEvent_TagToPray"]

    def call(package, class_name, name, *parameters):
        return expression("EX_CallMath", StackNode=blueprint.function(package, class_name, name), Parameters=list(parameters))

    def table(package=TABLE_PACKAGE):
        asset = blueprint.asset(package, "/Script/Engine", "StringTable", package.rsplit("/", 1)[1])
        return call("/Script/Engine", "KismetStringTableLibrary", "GetTableId", expression("EX_ObjectConst", Value=asset))

    key = blueprint.local(FUNCTION, "SGMod_DeityKey", "StrProperty", 16)
    statue = blueprint.local(FUNCTION, "SGMod_DeityStatue", "StrProperty", 16)
    tag_name = call("/Script/GameplayTags", "BlueprintGameplayTagLibrary", "GetTagName", copy.deepcopy(deity_tag))
    model = blueprint.local(FUNCTION, "SGMod_DeityModel", "StrProperty", 16)
    set_mesh = copy.deepcopy(blueprint.at(FUNCTION, PLAIN_MESH))
    mesh_call = set_mesh["AssignmentExpression"]
    assert mesh_call["ContextExpression"]["VirtualFunctionName"] == "SetStaticMesh"
    assert blueprint.at(FUNCTION, PLAIN_END)["$type"].endswith("EX_PopExecutionFlow, UAssetAPI")
    loaded = call(
        "/Script/Engine", "KismetSystemLibrary", "LoadAsset_Blocking", expression("EX_SoftObjectConst", Value=copy.deepcopy(model))
    )
    mesh_class = blueprint.native_class("/Script/Engine", "StaticMesh")
    mesh_call["ContextExpression"]["Parameters"] = [expression("EX_DynamicCast", ClassPtr=mesh_class, Target=loaded)]
    # The bytes the game skips when the component is missing: the cast and the load take 20 more than the mesh did.
    mesh_call["Offset"] += 20
    unknown = Label()
    by_name = Label()
    code = [
        named_statue := Label(),
        let(key, call("/Script/Engine", "KismetStringLibrary", "Conv_NameToString", tag_name)),
        expression(
            "EX_JumpIfNot",
            CodeOffset=by_name,
            BooleanExpression=call(
                "/Script/Engine",
                "KismetStringTableLibrary",
                "IsRegisteredTableEntry",
                table(MODEL_TABLE_PACKAGE),
                copy.deepcopy(key),
            ),
        ),
        let(
            model,
            call(
                "/Script/Engine",
                "KismetStringTableLibrary",
                "GetTableEntrySourceString",
                table(MODEL_TABLE_PACKAGE),
                copy.deepcopy(key),
            ),
        ),
        copy.deepcopy(blueprint.at(FUNCTION, PLAIN_TRANSFORM)),
        copy.deepcopy(blueprint.at(FUNCTION, PLAIN_COMPONENT)),
        set_mesh,
        expression("EX_Jump", CodeOffset=PLAIN_END),
        by_name,
        expression(
            "EX_JumpIfNot",
            CodeOffset=unknown,
            BooleanExpression=call(
                "/Script/Engine", "KismetStringTableLibrary", "IsRegisteredTableEntry", table(), copy.deepcopy(key)
            ),
        ),
        let(
            statue,
            call("/Script/Engine", "KismetStringTableLibrary", "GetTableEntrySourceString", table(), copy.deepcopy(key)),
        ),
    ]
    for name, offset in STATUES.items():
        is_named = call(
            "/Script/Engine",
            "KismetStringLibrary",
            "EqualEqual_StrStr",
            copy.deepcopy(statue),
            expression("EX_StringConst", Value=name),
        )
        code += [
            expression("EX_JumpIfNot", CodeOffset=(other := Label()), BooleanExpression=is_named),
            expression("EX_Jump", CodeOffset=offset),
            other,
        ]
    code += [unknown, copy.deepcopy(destroy), expression("EX_Jump", CodeOffset=AFTER_UNKNOWN_DEITY)]
    blueprint.append(FUNCTION, code)
    # A jump takes 5 bytes of the call's 14.
    filler = [expression("EX_Nothing") for _ in range(AFTER_UNKNOWN_DEITY - UNKNOWN_DEITY - 5)]
    blueprint.replace(FUNCTION, UNKNOWN_DEITY, [expression("EX_Jump", CodeOffset=named_statue)] + filler)
