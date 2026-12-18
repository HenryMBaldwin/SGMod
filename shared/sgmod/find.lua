--- Finds live instances of a class by its short name, such as "NG_PlayerController".

local arguments = require("sgmod.core.arguments")
local util = require("sgmod.core.util")

local Find = {}

--- The first live, non-default instance of the class, or nil.
---@param class_name string Short class name, without a path or prefix.
---@return any?
function Find.first(class_name)
    arguments.check("sg.find.first", "class_name", class_name, "string")
    local object = FindFirstOf(class_name)
    if util.valid(object) then
        return object
    end
    return nil
end

--- Every live, non-default instance of the class. An empty list when there are none.
--- Slow: UE4SS walks the whole object array. Avoid calling it every frame.
---@param class_name string Short class name, without a path or prefix.
---@return any[]
function Find.all(class_name)
    arguments.check("sg.find.all", "class_name", class_name, "string")
    local found = {}
    local objects = FindAllOf(class_name)
    if objects then
        for _, object in ipairs(objects) do
            if util.valid(object) then
                found[#found + 1] = object
            end
        end
    end
    return found
end

return Find
