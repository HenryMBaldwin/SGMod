return {
    {
        "safe returns value or nil",
        function()
            local util = require("sgmod.core.util")
            assert(util.safe(function()
                return 5
            end) == 5)
            assert(util.safe(function()
                error("x")
            end) == nil)
        end,
    },

    {
        "valid handles nil, dead and throwing objects",
        function(stub)
            local util = require("sgmod.core.util")
            local object = stub.object("A")
            assert(util.valid(object))
            object:Destroy()
            assert(not util.valid(object))
            assert(not util.valid(nil))
            assert(not util.valid({
                IsValid = function()
                    error("boom")
                end,
            }))
        end,
    },

    {
        "identity combines address and name",
        function(stub)
            local util = require("sgmod.core.util")
            local first, second = stub.object("Foo_C_1"), stub.object("Foo_C_2")
            assert(util.identity(first):match(":Foo_C_1$"))
            assert(util.identity(first) ~= util.identity(second))
            assert(util.identity({}) == nil)
        end,
    },

    {
        "list snapshots arrays and skips unreadable elements",
        function()
            local util = require("sgmod.core.util")
            local array = setmetatable({}, {
                __len = function()
                    return 3
                end,
                __index = function(_, i)
                    if i == 2 then
                        error("bad")
                    end
                    return i * 10
                end,
            })
            local items = util.list(array)
            assert(#items == 2 and items[1] == 10 and items[2] == 30)
            assert(#util.list(nil) == 0)
        end,
    },

    {
        "list unwraps parameter wrappers from function return values",
        function(stub)
            local util = require("sgmod.core.util")
            local item = stub.object("Seed_KillHeal", "NG_ItemAsset")
            local items = util.list({ stub.param(item), item })
            assert(#items == 2 and items[1] == item and items[2] == item)
            assert(util.unwrap(5) == 5 and util.unwrap(item) == item)
        end,
    },

    {
        "merge overrides nested keys",
        function()
            local util = require("sgmod.core.util")
            local merged = util.merge({ a = 1, nested = { x = 1, y = 2 } }, { nested = { y = 3 }, b = 2 })
            assert(merged.a == 1 and merged.b == 2)
            assert(merged.nested.x == 1 and merged.nested.y == 3)
        end,
    },

    {
        "file helpers round-trip",
        function()
            local util = require("sgmod.core.util")
            local path = SGMOD_ROOT .. "/file.txt"
            assert(util.write_file(path, "a"))
            assert(util.append_file(path, "b"))
            assert(util.read_file(path) == "ab")
            assert(util.read_file(SGMOD_ROOT .. "/missing") == nil)
            assert(util.trim("  x y \n") == "x y")
        end,
    },
}
