"""Shows the icon a string table names for the deity prayed to, ahead of the game's own five."""

import copy

TABLE_PACKAGE = "/Game/Mods/SGMod/DeityIcons"
FUNCTION = "GetDietyIcon"
FIRST_CHECK = 0
AFTER_FIRST_CHECK = 89
RETURN_TEXTURE = 525
SET_TEXTURE = 549


def edit(blueprint):
    first_check = blueprint.at(FUNCTION, FIRST_CHECK)
    items = first_check["AssignmentExpression"]["Parameters"][0]["ObjectExpression"]["StructExpression"]["ArrayVariable"]
    assert items["Variable"]["New"]["Path"] == ["Items"]
    set_texture = blueprint.at(FUNCTION, SET_TEXTURE)
    texture = set_texture["VariableExpression"]
    assert texture["Variable"]["New"]["Path"] == ["loc_DietyTexture"]
    texture_class = blueprint.native_class("/Script/Engine", "Texture2D")

    def call(package, class_name, name, *parameters):
        return expression("EX_CallMath", StackNode=blueprint.function(package, class_name, name), Parameters=list(parameters))

    def table():
        asset = blueprint.asset(TABLE_PACKAGE, "/Script/Engine", "StringTable", TABLE_PACKAGE.rsplit("/", 1)[1])
        return call("/Script/Engine", "KismetStringTableLibrary", "GetTableId", expression("EX_ObjectConst", Value=asset))

    prayed_to = copy.deepcopy(items)
    prayed_to["Variable"]["New"]["Path"] = ["PrayerTag"]
    blueprint.export_name("PrayerTag")
    key = blueprint.local(FUNCTION, "SGMod_DeityKey", "StrProperty", 16)
    path = blueprint.local(FUNCTION, "SGMod_IconPath", "StrProperty", 16)
    tag_name = call("/Script/GameplayTags", "BlueprintGameplayTagLibrary", "GetTagName", prayed_to)
    loaded = call(
        "/Script/Engine",
        "KismetSystemLibrary",
        "LoadAsset_Blocking",
        expression("EX_SoftObjectConst", Value=copy.deepcopy(path)),
    )
    game_icon = Label()
    blueprint.append(
        FUNCTION,
        [
            named_icon := Label(),
            let(key, call("/Script/Engine", "KismetStringLibrary", "Conv_NameToString", tag_name)),
            expression(
                "EX_JumpIfNot",
                CodeOffset=game_icon,
                BooleanExpression=call(
                    "/Script/Engine", "KismetStringTableLibrary", "IsRegisteredTableEntry", table(), copy.deepcopy(key)
                ),
            ),
            let(
                path,
                call("/Script/Engine", "KismetStringTableLibrary", "GetTableEntrySourceString", table(), copy.deepcopy(key)),
            ),
            expression(
                "EX_LetObj",
                VariableExpression=copy.deepcopy(texture),
                AssignmentExpression=expression("EX_DynamicCast", ClassPtr=texture_class, Target=loaded),
            ),
            expression("EX_Jump", CodeOffset=RETURN_TEXTURE),
            game_icon,
            copy.deepcopy(first_check),
            expression("EX_Jump", CodeOffset=AFTER_FIRST_CHECK),
        ],
    )
    # A jump takes 5 bytes of the check's 89.
    filler = [expression("EX_Nothing") for _ in range(AFTER_FIRST_CHECK - FIRST_CHECK - 5)]
    blueprint.replace(FUNCTION, FIRST_CHECK, [expression("EX_Jump", CodeOffset=named_icon)] + filler)
