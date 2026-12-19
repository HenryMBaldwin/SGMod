return {
    blessing_entries = 6,
    catalog = true,
    checks = {
        construct_write = {
            detail = "Statue1 received Gameplay.Prayer.Matriarch",
            pass = true,
        },
        deities = {
            detail = "unknown deity tags: 0; icons that did not load: none",
            pass = true,
        },
        equipped_in_catalog = {
            detail = "3 of 3 equipped items in the catalog",
            pass = true,
        },
        find_then_load = {
            detail = "not found before LoadAsset, found after",
            pass = true,
        },
        game_paths = {
            detail = "all 21 paths resolve",
            pass = true,
        },
        native_hook = {
            detail = "3 GetRandomItem calls",
            pass = true,
        },
        timer_thread = {
            detail = "on the game thread",
            pass = true,
        },
    },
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
                detail = "Gameplay.Prayer.Tree",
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
    player_bones = 142,
    status = "complete",
}
