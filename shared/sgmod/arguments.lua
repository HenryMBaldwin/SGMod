--- Argument checks for the public API: a wrong type is an error at the mod's call site.

local Arguments = {}

--- Raises an error at the caller of the public function unless value has the expected Lua type.
---@param function_name string The public name, such as "sg.timer.every".
---@param name string The argument's name.
---@param value any
---@param expected type
---@param optional boolean? Accept nil as well.
function Arguments.check(function_name, name, value, expected, optional)
    if type(value) == expected or (optional and value == nil) then
        return
    end
    error(string.format("%s: %s must be a %s, got %s", function_name, name, expected, type(value)), 3)
end

return Arguments
