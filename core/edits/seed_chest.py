"""Leaves a seed chest open after a pick, without the seed taken, once for each SGMod.PickAgain among its tags."""

import copy

FUNCTION = "ExecuteUbergraph_BP_SeedChoice_Base"
PICK_AGAIN = "SGMod.PickAgain"
PICKED = "SGMod.Picked"
ARRAY_LENGTH = 100
PICK_GUARD_SET = 1426
MARK_USED = 1775
AFTER_MARK_USED = 1789
SHOW_ITEMS = 4189
ARRAY_CLEAR = 4560


def edit(blueprint):
    mark_used = blueprint.at(FUNCTION, MARK_USED)
    assert mark_used["VirtualFunctionName"] == "SetHasBeenUsed"
    guard = blueprint.at(FUNCTION, PICK_GUARD_SET)
    assert guard["VariableExpression"]["Variable"]["New"]["Path"] == ["Temp_bool_IsClosed_Variable_2"]
    clear = blueprint.at(FUNCTION, ARRAY_CLEAR)
    items = clear["ContextExpression"]["Parameters"][0]
    assert items["Variable"]["New"]["Path"] == ["Items"]
    length = blueprint.at(FUNCTION, ARRAY_LENGTH)["Expression"]
    assert length["$type"].endswith("EX_Context, UAssetAPI")
    shown = blueprint.at(FUNCTION, SHOW_ITEMS)["VariableExpression"]
    assert shown["Variable"]["New"]["Path"] == ["CallFunc_IsValid_ReturnValue_4"]

    def variable(template, name):
        changed = copy.deepcopy(template)
        changed["Variable"]["New"]["Path"] = [name]
        return changed

    def array_call(template, name, *parameters):
        call = copy.deepcopy(template)
        call["ContextExpression"]["StackNode"] = blueprint.function("/Script/Engine", "KismetArrayLibrary", name)
        call["ContextExpression"]["Parameters"] = list(parameters)
        return call

    def math(name, *parameters):
        return expression(
            "EX_CallMath",
            StackNode=blueprint.function("/Script/Engine", "KismetMathLibrary", name),
            Parameters=list(parameters),
        )

    picked = variable(guard["VariableExpression"], "K2Node_Event_Index")
    tags = variable(items, "Tags")
    tags["Variable"]["New"]["ResolvedOwner"] = blueprint.native_class("/Script/Engine", "Actor")
    for name in ("Tags", PICK_AGAIN, PICKED):
        blueprint.export_name(name)
    tag = blueprint.local(FUNCTION, "SGMod_PickTag", "NameProperty", 8)
    place = blueprint.local(FUNCTION, "SGMod_PickTagPlace", "IntProperty", 4)
    has_tag = math("GreaterEqual_IntInt", copy.deepcopy(place), expression("EX_IntConst", Value=0))
    several_left = math(
        "Greater_IntInt", array_call(length, "Array_Length", copy.deepcopy(items)), expression("EX_IntConst", Value=1)
    )
    open_guard = copy.deepcopy(guard)
    open_guard["AssignmentExpression"] = expression("EX_False")
    last_pick = Label()
    blueprint.append(
        FUNCTION,
        [
            after_equip := Label(),
            let(tag, expression("EX_NameConst", Value=PICK_AGAIN)),
            let(place, array_call(length, "Array_Find", copy.deepcopy(tags), copy.deepcopy(tag))),
            expression("EX_JumpIfNot", CodeOffset=last_pick, BooleanExpression=has_tag),
            expression("EX_JumpIfNot", CodeOffset=last_pick, BooleanExpression=several_left),
            array_call(clear, "Array_Remove", copy.deepcopy(tags), copy.deepcopy(place)),
            let(tag, expression("EX_NameConst", Value=PICKED)),
            array_call(clear, "Array_Add", copy.deepcopy(tags), copy.deepcopy(tag)),
            open_guard,
            array_call(clear, "Array_Remove", copy.deepcopy(items), copy.deepcopy(picked)),
            array_call(clear, "Array_Remove", variable(items, "ItemAssets"), copy.deepcopy(picked)),
            expression("EX_Jump", CodeOffset=SHOW_ITEMS),
            last_pick,
            copy.deepcopy(mark_used),
            expression("EX_Jump", CodeOffset=AFTER_MARK_USED),
        ],
    )
    # A jump takes 5 bytes of the call's 14.
    filler = [expression("EX_Nothing") for _ in range(AFTER_MARK_USED - MARK_USED - 5)]
    blueprint.replace(FUNCTION, MARK_USED, [expression("EX_Jump", CodeOffset=after_equip)] + filler)
