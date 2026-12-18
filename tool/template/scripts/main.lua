local sg = require("sgmod")
local mod = sg.mod()

sg.events.on("catalog_ready", function(event)
    mod.log:info("{{name}} is running; the game has %d items", #event.items)
end)
