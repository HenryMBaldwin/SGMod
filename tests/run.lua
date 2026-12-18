-- Usage: lua tests/run.lua  (from the repo root)
local root = arg and arg[0] and arg[0]:match("^(.*)/tests/run%.lua$") or "."
package.path = root .. "/SGCore/scripts/?.lua;" .. root .. "/tests/?.lua;" .. package.path

local tmp = os.tmpname()
os.remove(tmp)
os.execute("mkdir -p '" .. tmp .. "/logs' '" .. tmp .. "/mods'")
SGCORE_ROOT = tmp

local stub = require("ue4ss_stub")
local real_print = print

local function fresh()
    for name in pairs(package.loaded) do
        if name:match("^sgmod") then package.loaded[name] = nil end
    end
    stub.install()
end

local passed, failed = 0, {}
local files = { "test_util", "test_log", "test_guard", "test_tick" }

for _, file in ipairs(files) do
    local cases = dofile(root .. "/tests/" .. file .. ".lua")
    for _, case in ipairs(cases) do
        fresh()
        local ok, err = xpcall(case[2], debug.traceback, stub)
        if ok then
            passed = passed + 1
        else
            failed[#failed + 1] = file .. ": " .. case[1] .. "\n" .. tostring(err)
        end
    end
end

print = real_print
os.execute("rm -rf '" .. tmp .. "'")
for _, f in ipairs(failed) do print("FAIL " .. f) end
print(string.format("%d passed, %d failed", passed, #failed))
os.exit(#failed == 0 and 0 or 1)
