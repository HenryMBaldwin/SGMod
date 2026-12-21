-- Usage: lua tests/run.lua  (from the repo root)
local repo = arg and arg[0] and arg[0]:match("^(.*)/tests/run%.lua$") or "."

-- UE4SS's shared search paths.
package.path = table.concat({
    repo .. "/shared/?.lua",
    repo .. "/shared/?/?.lua",
    repo .. "/tests/?.lua",
}, ";")

local temp_root = os.tmpname()
os.remove(temp_root)
local ue4ss_root = temp_root .. "/NinjaGarden/Binaries/Win64/ue4ss"
os.execute("mkdir -p '" .. ue4ss_root .. "/Mods'")
SGMOD_ROOT = ue4ss_root .. "/Mods"
SGMOD_SAVES = temp_root .. "/SaveGames/Steam"
os.execute("mkdir -p '" .. SGMOD_SAVES .. "' && touch '" .. SGMOD_SAVES .. "/steam_autocloud.vdf'")

local stub = require("ue4ss_stub")
local real_print = print

local function reset_sdk()
    for module_name in pairs(package.loaded) do
        if module_name:match("^sgmod") then
            package.loaded[module_name] = nil
        end
    end
    stub.install()
    os.remove(SGMOD_SAVES .. "/sgmod_unlocks.sav")
    os.remove(ue4ss_root .. "/UE4SS-settings.ini")
    os.remove(ue4ss_root .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua")
end

local test_files = {
    "test_sgmod",
    "test_paths",
    "test_util",
    "test_json",
    "test_log",
    "test_report",
    "test_timer",
    "test_mod",
    "test_hooks",
    "test_wrappers",
    "test_game_paths",
    "test_player",
    "test_items",
    "test_register",
    "test_from_file",
    "test_loader",
    "test_deities",
    "test_events",
    "test_ui",
    "test_attach",
    "test_kinds",
    "test_unlock_captions",
    "test_register_deities",
    "test_interactable",
    "test_enemies",
    "test_weapon",
    "test_defaults",
    "test_curses",
    "test_encounters",
    "test_offers",
    "test_drops",
    "test_edits",
    "test_build_overlay",
    "test_examples",
    "test_constraint_check",
    "test_validation",
    "test_isolation",
}
local passed, failures = 0, {}

for _, file in ipairs(test_files) do
    local cases = dofile(repo .. "/tests/" .. file .. ".lua")
    for _, case in ipairs(cases) do
        local case_name, case_fn = case[1], case[2]
        reset_sdk()
        local ok, err = xpcall(case_fn, debug.traceback, stub)
        if ok then
            passed = passed + 1
        else
            failures[#failures + 1] = file .. ": " .. case_name .. "\n" .. tostring(err)
        end
    end
end

print = real_print
os.execute("rm -rf '" .. temp_root .. "'")
for _, failure in ipairs(failures) do
    print("FAIL " .. failure)
end
print(string.format("%d passed, %d failed", passed, #failures))
os.exit(#failures == 0 and 0 or 1)
