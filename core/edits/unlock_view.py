"""Makes the unlock screen show an unlock's own caption when a string table holds one under the unlock's tag."""

import copy

TABLE_PACKAGE = "/Game/Mods/SGMod/UnlockCaptions"
FUNCTION = "ExecuteUbergraph_W_UnlockView"
FIRST_FAMILY_CHECK = 3043
SECOND_FAMILY_CHECK = 3122
CAPTION_SET = 2615
GAME_CAPTION = 3352


def edit(blueprint):
    family_check = blueprint.at(FUNCTION, FIRST_FAMILY_CHECK)
    unlock_tag = family_check["AssignmentExpression"]["Parameters"][0]
    assert unlock_tag["ContextExpression"]["Variable"]["New"]["Path"] == ["ProgressionTag"]
    set_caption = copy.deepcopy(blueprint.at(FUNCTION, GAME_CAPTION))
    assert set_caption["ContextExpression"]["VirtualFunctionName"] == "SetText"

    def call(package, class_name, name, *parameters):
        return expression(
            "EX_CallMath", StackNode=blueprint.function(package, class_name, name), Parameters=list(parameters)
        )

    def table():
        asset = blueprint.asset(TABLE_PACKAGE, "/Script/Engine", "StringTable", TABLE_PACKAGE.rsplit("/", 1)[1])
        return call(
            "/Script/Engine", "KismetStringTableLibrary", "GetTableId", expression("EX_ObjectConst", Value=asset)
        )

    key = blueprint.local(FUNCTION, "SGMod_UnlockKey", "StrProperty", 16)
    tag_name = call("/Script/GameplayTags", "BlueprintGameplayTagLibrary", "GetTagName", copy.deepcopy(unlock_tag))
    read_key = let(key, call("/Script/Engine", "KismetStringLibrary", "Conv_NameToString", tag_name))
    caption = blueprint.local(FUNCTION, "SGMod_UnlockCaption", "TextProperty", 16)
    read_caption = let(
        caption, call("/Script/Engine", "KismetTextLibrary", "TextFromStringTable", table(), copy.deepcopy(key))
    )
    set_caption["ContextExpression"]["Parameters"] = [copy.deepcopy(caption)]
    game_captions = Label()
    has_caption = call(
        "/Script/Engine", "KismetStringTableLibrary", "IsRegisteredTableEntry", table(), copy.deepcopy(key)
    )
    blueprint.append(
        FUNCTION,
        [
            own_caption := Label(),
            read_key,
            expression("EX_JumpIfNot", CodeOffset=game_captions, BooleanExpression=has_caption),
            read_caption,
            set_caption,
            expression("EX_Jump", CodeOffset=CAPTION_SET),
            game_captions,
            copy.deepcopy(family_check),
            expression("EX_Jump", CodeOffset=SECOND_FAMILY_CHECK),
        ],
    )
    # A jump takes 5 bytes of the check's 79.
    filler = [expression("EX_Nothing") for _ in range(SECOND_FAMILY_CHECK - FIRST_FAMILY_CHECK - 5)]
    blueprint.replace(FUNCTION, FIRST_FAMILY_CHECK, [expression("EX_Jump", CodeOffset=own_caption)] + filler)
