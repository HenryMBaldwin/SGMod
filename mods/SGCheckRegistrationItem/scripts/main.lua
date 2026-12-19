-- SGCheckRegistrationItem: its content.json declares the test seed SGCheckRegistration looks for.
-- Also holds a claim on GetRandomItem, so the check can test claims across mods.

local sg = require("sgmod")

sg.hooks.native(sg.game.paths.functions.get_random_item, { after = function() end, mutates = true })
