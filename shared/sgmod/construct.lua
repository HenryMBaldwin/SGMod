--- Callbacks for newly constructed objects of a class, on UE4SS's NotifyOnNewObject.

local arguments = require("sgmod.core.arguments")
local report = require("sgmod.core.report")

local Construct = {}

---@class SG.ConstructHandle
---@field class_path string
---@field active boolean
---@field reason string? Always nil: construction callbacks are never refused.
local ConstructHandle = {}
ConstructHandle.__index = ConstructHandle

--- Stops the callback. UE4SS drops its registration the next time an object of the class is constructed.
function ConstructHandle:remove()
    self.active = false
end

--- Calls fn with each new object of the class or a subclass, right after StaticConstructObject creates it.
--- This is construction, not spawning: the object may not be initialized, placed in the world or set up yet.
---@param class_path SG.ClassName|string One of the game's classes, such as "NG_PlayerState", or a full path such as "/Script/Engine.Actor".
---@param fn fun(object: any)
---@return SG.ConstructHandle
function Construct.on_construct(class_path, fn)
    if type(class_path) ~= "string" then
        error('sg.on_construct: class_path must be a class such as "NG_PlayerState", or a full path', 2)
    end
    local full_path, err = require("sgmod.game.paths").class_path(class_path)
    if not full_path then
        error("sg.on_construct: " .. err, 2)
    end
    class_path = full_path
    arguments.check("sg.on_construct", "fn", fn, "function")
    local handle = setmetatable({ class_path = class_path, active = true }, ConstructHandle)
    local protected = report.protect(fn, report.label("on_construct " .. class_path:match("[^./]+$"), 2))
    -- UE4SS's Types.lua types this callback as fun(); UE4SS passes the object and unregisters it when it returns true.
    ---@diagnostic disable-next-line: redundant-parameter, redundant-return-value
    NotifyOnNewObject(class_path, function(object)
        if not handle.active then
            ---@diagnostic disable-next-line: redundant-return-value
            return true
        end
        protected(object)
    end)
    return handle
end

return Construct
