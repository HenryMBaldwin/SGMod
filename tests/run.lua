-- Usage: lua tests/run.lua  (from the repo root)
local repo = arg and arg[0] and arg[0]:match("^(.*)/tests/run%.lua$") or "."
package.path = repo .. "/SGCore/scripts/?.lua;" .. repo .. "/tests/?.lua;" .. package.path

local temp_root = os.tmpname()
os.remove(temp_root)
os.execute("mkdir -p '" .. temp_root .. "/logs' '" .. temp_root .. "/mods'")
SGCORE_ROOT = temp_root

local stub = require("ue4ss_stub")
local real_print = print

local function reset_sdk()
    for module_name in pairs(package.loaded) do
        if module_name:match("^sgmod") then
            package.loaded[module_name] = nil
        end
    end
    stub.install()
end

local test_files = { "test_util", "test_log", "test_guard", "test_tick" }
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
