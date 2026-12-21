"""Gives a blessing of a deity the game does not know the card and sound of the game deity a string table names."""

import copy

TABLE_PACKAGE = "/Game/Mods/SGMod/DeityStatues"
# Each function's first deity check, the statement after it, and where each game deity's branch starts.
LOOK = ("SetDietySpecifics", 92, 144, {"Dream": 539, "Heretic": 614, "Keeper": 432, "Matriarch": 689, "Reflection": 432, "Tree": 764})
SOUND = ("PlayBlessingSound", 43, 117, {"Dream": 587, "Heretic": 671, "Keeper": 695, "Matriarch": 719, "Reflection": 743, "Tree": 767})


def edit(blueprint):
    def call(package, class_name, name, *parameters):
        return expression("EX_CallMath", StackNode=blueprint.function(package, class_name, name), Parameters=list(parameters))

    def table():
        asset = blueprint.asset(TABLE_PACKAGE, "/Script/Engine", "StringTable", TABLE_PACKAGE.rsplit("/", 1)[1])
        return call("/Script/Engine", "KismetStringTableLibrary", "GetTableId", expression("EX_ObjectConst", Value=asset))

    for function, first_check, after_first_check, branches in (LOOK, SOUND):
        check = blueprint.at(function, first_check)
        deity_tag, first_deity = check["AssignmentExpression"]["Parameters"]
        assert first_deity["Value"] == "Gameplay.Prayer.Dream"
        key = blueprint.local(function, "SGMod_DeityKey", "StrProperty", 16)
        like = blueprint.local(function, "SGMod_DeityLike", "StrProperty", 16)
        tag_name = call("/Script/GameplayTags", "BlueprintGameplayTagLibrary", "GetTagName", copy.deepcopy(deity_tag))
        game_deity = Label()
        code = [
            named_deity := Label(),
            let(key, call("/Script/Engine", "KismetStringLibrary", "Conv_NameToString", tag_name)),
            expression(
                "EX_JumpIfNot",
                CodeOffset=game_deity,
                BooleanExpression=call(
                    "/Script/Engine", "KismetStringTableLibrary", "IsRegisteredTableEntry", table(), copy.deepcopy(key)
                ),
            ),
            let(
                like,
                call("/Script/Engine", "KismetStringTableLibrary", "GetTableEntrySourceString", table(), copy.deepcopy(key)),
            ),
        ]
        for name, offset in branches.items():
            is_named = call(
                "/Script/Engine",
                "KismetStringLibrary",
                "EqualEqual_StrStr",
                copy.deepcopy(like),
                expression("EX_StringConst", Value=name),
            )
            code += [
                expression("EX_JumpIfNot", CodeOffset=(other := Label()), BooleanExpression=is_named),
                expression("EX_Jump", CodeOffset=offset),
                other,
            ]
        code += [game_deity, copy.deepcopy(check), expression("EX_Jump", CodeOffset=after_first_check)]
        blueprint.append(function, code)
        # A jump takes 5 bytes of the check.
        filler = [expression("EX_Nothing") for _ in range(after_first_check - first_check - 5)]
        blueprint.replace(function, first_check, [expression("EX_Jump", CodeOffset=named_deity)] + filler)
