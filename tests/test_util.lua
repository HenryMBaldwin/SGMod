return {
    { "safe returns value or nil", function()
        local util = require("sgmod.util")
        assert(util.safe(function() return 5 end) == 5)
        assert(util.safe(function() error("x") end) == nil)
    end },

    { "valid handles nil, dead and throwing objects", function(stub)
        local util = require("sgmod.util")
        local o = stub.object("A")
        assert(util.valid(o))
        o:Destroy()
        assert(not util.valid(o))
        assert(not util.valid(nil))
        assert(not util.valid({ IsValid = function() error("boom") end }))
    end },

    { "key combines address and name", function(stub)
        local util = require("sgmod.util")
        local a, b = stub.object("Foo_C_1"), stub.object("Foo_C_2")
        assert(util.key(a):match(":Foo_C_1$"))
        assert(util.key(a) ~= util.key(b))
        assert(util.key({}) == nil)
    end },

    { "list snapshots arrays and skips unreadable elements", function()
        local util = require("sgmod.util")
        local arr = setmetatable({}, {
            __len = function() return 3 end,
            __index = function(_, i) if i == 2 then error("bad") end return i * 10 end,
        })
        local l = util.list(arr)
        assert(#l == 2 and l[1] == 10 and l[2] == 30)
        assert(#util.list(nil) == 0)
    end },

    { "merge overrides nested keys", function()
        local util = require("sgmod.util")
        local m = util.merge({ a = 1, n = { x = 1, y = 2 } }, { n = { y = 3 }, b = 2 })
        assert(m.a == 1 and m.b == 2 and m.n.x == 1 and m.n.y == 3)
    end },

    { "file helpers round-trip", function()
        local util = require("sgmod.util")
        local p = SGCORE_ROOT .. "/f.txt"
        assert(util.write_file(p, "a"))
        assert(util.append_file(p, "b"))
        assert(util.read_file(p) == "ab")
        assert(util.read_file(SGCORE_ROOT .. "/missing") == nil)
        assert(util.trim("  x y \n") == "x y")
    end },
}
