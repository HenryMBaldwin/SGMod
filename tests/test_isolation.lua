local NATIVE = "/Script/NinjaGarden.NG_ItemBlueprintFunctionLibrary:GetRandomItem"

-- Loads a fresh copy of the SDK as if in its own UE4SS Lua state, for the mod named mod_name.
-- The copy gets its own ModRef; shared variables stay process-wide, as in UE4SS.
local function load_copy(stub, mod_name)
    for module_name in pairs(package.loaded) do
        if module_name:match("^sgmod") then
            package.loaded[module_name] = nil
        end
    end
    os.execute("mkdir -p '" .. SGMOD_ROOT .. "/" .. mod_name .. "/scripts'")
    local mod_ref = stub.new_mod_ref()
    ModRef = mod_ref
    local package_path = package.path
    package.path = package_path .. ";" .. SGMOD_ROOT .. "/" .. mod_name .. "/scripts/?.lua"
    local sgmod = require("sgmod")
    local mod = sgmod.mod()
    package.path = package_path
    return { sgmod = sgmod, mod = mod, mod_ref = mod_ref, package_path_entry = mod_name }
end

-- Runs fn with ModRef and package.path set up for copy, as UE4SS would for calls in that mod's state.
local function inside(copy, fn)
    local package_path = package.path
    ModRef = copy.mod_ref
    package.path = package_path .. ";" .. SGMOD_ROOT .. "/" .. copy.package_path_entry .. "/scripts/?.lua"
    local ok, result = pcall(fn)
    package.path = package_path
    assert(ok, result)
    return result
end

local function read(path)
    return require("sgmod.core.util").read_file(path) or ""
end

return {
    {
        "each copy logs only to its own mod's file",
        function(stub)
            local first = load_copy(stub, "IsolationA")
            local second = load_copy(stub, "IsolationB")
            first.sgmod.log.core:info("from A")
            second.sgmod.log.core:info("from B")
            local file_a = read(SGMOD_ROOT .. "/IsolationA/IsolationA.log")
            local file_b = read(SGMOD_ROOT .. "/IsolationB/IsolationB.log")
            assert(file_a:match("from A") and not file_a:match("from B"))
            assert(file_b:match("from B") and not file_b:match("from A"))
        end,
    },

    {
        "missing-asset reports are per copy",
        function(stub)
            local first = load_copy(stub, "AssetsA")
            local second = load_copy(stub, "AssetsB")
            first.sgmod.assets.load("/Game/Missing.Missing")
            second.sgmod.assets.load("/Game/Missing.Missing")
            assert(read(SGMOD_ROOT .. "/AssetsA/AssetsA.log"):match("asset not found"))
            assert(read(SGMOD_ROOT .. "/AssetsB/AssetsB.log"):match("asset not found"))
        end,
    },

    {
        "claims contend across copies and survive the holder's reload",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local holder = load_copy(stub, "ClaimHolder")
            local rival = load_copy(stub, "ClaimRival")
            local held = inside(holder, function()
                return holder.sgmod.hooks.native(NATIVE, { after = function() end, mutates = true })
            end)
            assert(held.active)
            local refused = inside(rival, function()
                return rival.sgmod.hooks.native(NATIVE, { after = function() end, mutates = true })
            end)
            assert(not refused.active and refused.reason:match("ClaimHolder"))

            inside(holder, function()
                holder.mod_ref.OnUnload()
            end)
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == nil)
            local reloaded = load_copy(stub, "ClaimHolder")
            local reclaimed = inside(reloaded, function()
                return reloaded.sgmod.hooks.native(NATIVE, { after = function() end, mutates = true })
            end)
            assert(reclaimed.active)
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == "ClaimHolder")
        end,
    },

    {
        "a claim is released even when the mod replaced ModRef.OnUnload",
        function(stub)
            stub.loaded_functions[NATIVE] = true
            local copy = load_copy(stub, "Overwriter")
            inside(copy, function()
                copy.sgmod.hooks.native(NATIVE, { after = function() end, mutates = true })
            end)
            local own_cleanup_ran = false
            copy.mod_ref.OnUnload = function()
                own_cleanup_ran = true
            end
            stub.advance_frames(1)
            assert(read(SGMOD_ROOT .. "/Overwriter/Overwriter.log"):match("ModRef%.OnUnload was replaced"))
            inside(copy, function()
                copy.mod_ref.OnUnload()
            end)
            assert(own_cleanup_ran)
            assert(stub.shared_variables["sgmod.claim:" .. NATIVE] == nil)
        end,
    },
}
