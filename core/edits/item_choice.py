"""Keeps the choice screen open after a pick from a seed chest that has not been used up."""

import copy

FUNCTION = "ExecuteUbergraph_W_ItemChoice"
CLOSE = 2369
AFTER_CLOSE = 2383
ITEM_OF_ENTRY = 2128
CAST_TO_CHEST = 2652
CAST_WORKED = 2688
STOP_UNLESS_CHEST = 2717


def edit(blueprint):
    close = blueprint.at(FUNCTION, CLOSE)
    assert close["VirtualFunctionName"] == "CloseWidget"
    cast = blueprint.at(FUNCTION, CAST_TO_CHEST)
    chest = cast["Variable"]
    assert chest["Variable"]["New"]["Path"] == ["K2Node_DynamicCast_AsBP_Seed_Choice_Base"]
    worked = blueprint.at(FUNCTION, CAST_WORKED)
    is_chest = blueprint.at(FUNCTION, STOP_UNLESS_CHEST)["BooleanExpression"]
    # The entry's Item is read through the same kind of context a chest's property needs.
    used_up = copy.deepcopy(blueprint.at(FUNCTION, ITEM_OF_ENTRY)["Expression"]["Target"])
    assert used_up["$type"].endswith("EX_Context, UAssetAPI")
    used_up["ObjectExpression"] = copy.deepcopy(chest)
    for pointer in (used_up["RValuePointer"], used_up["ContextExpression"]["Variable"]):
        pointer["New"].update(Path=["HasSelectedSeed"], ResolvedOwner=cast["Expression"]["ClassPtr"])
    blueprint.export_name("HasSelectedSeed")
    close_screen = Label()
    blueprint.append(
        FUNCTION,
        [
            after_pick := Label(),
            copy.deepcopy(cast),
            copy.deepcopy(worked),
            expression("EX_JumpIfNot", CodeOffset=close_screen, BooleanExpression=copy.deepcopy(is_chest)),
            expression("EX_JumpIfNot", CodeOffset=AFTER_CLOSE, BooleanExpression=used_up),
            close_screen,
            copy.deepcopy(close),
            expression("EX_Jump", CodeOffset=AFTER_CLOSE),
        ],
    )
    # A jump takes 5 bytes of the call's 14.
    filler = [expression("EX_Nothing") for _ in range(AFTER_CLOSE - CLOSE - 5)]
    blueprint.replace(FUNCTION, CLOSE, [expression("EX_Jump", CodeOffset=after_pick)] + filler)
