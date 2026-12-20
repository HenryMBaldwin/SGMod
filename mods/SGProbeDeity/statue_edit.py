"""Makes the game's prayer statue build the Heretic's statue for a deity it does not know, where it destroyed itself."""

HERETIC_BRANCH = 1075
DESTROY = 7221


def edit(blueprint):
    function = "ExecuteUbergraph_BP_Prayer_Statue"
    assert blueprint.at(function, DESTROY)["VirtualFunctionName"] == "K2_DestroyActor"
    # A jump takes 5 bytes of the call's 14.
    filler = [expression("EX_Nothing") for _ in range(9)]
    blueprint.replace(function, DESTROY, [expression("EX_Jump", CodeOffset=HERETIC_BRANCH)] + filler)
