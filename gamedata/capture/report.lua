return {
    blessing_entries = 6,
    catalog = true,
    fixture_status = "pass",
    fixtures = {
        events = {
            loot_list_generated = {
                count = 1,
                detail = "3 catalog items of 3",
            },
            statue_group_constructed = {
                count = 1,
            },
            statue_setup = {
                count = 2,
                detail = "Gameplay.Prayer.Matriarch",
            },
        },
        frames = 1,
        generate_loot_list_call = true,
        missing = {
        },
        panel = true,
        spawned = {
            seed_chest = true,
            statue_group = true,
        },
    },
    loaded_classes = {
        hud_root = true,
        seed_chest = true,
        statue_group = true,
    },
    lua_types = true,
    map = "L_Hub",
    object_dump = true,
    status = "complete",
}
