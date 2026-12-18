--- Small helpers for working with UE4SS objects, arrays and files.

local Util = {}

--- Calls fn with the given arguments and returns its result, or nil if it raised an error.
---@param fn function
---@param ... any
---@return any
function Util.safe(fn, ...)
    local ok, result = pcall(fn, ...)
    if ok then
        return result
    end
    return nil
end

--- True if the object exists and UE4SS reports it as valid.
---@param object any
---@return boolean
function Util.valid(object)
    if object == nil then
        return false
    end
    local ok, result = pcall(function()
        return object:IsValid()
    end)
    return ok and result == true
end

--- The object's FName as a string, or nil if it cannot be read.
---@param object any
---@return string?
function Util.nameof(object)
    return Util.safe(function()
        return object:GetFName():ToString()
    end)
end

--- The name of the object's class, or nil if it cannot be read.
---@param object any
---@return string?
function Util.classname(object)
    return Util.safe(function()
        return object:GetClass():GetFName():ToString()
    end)
end

--- The object's memory address, or nil if it cannot be read.
---@param object any
---@return integer?
function Util.addr(object)
    return Util.safe(function()
        return object:GetAddress()
    end)
end

--- Identity string for a live object, built from its address and FName.
---@param object any
---@return string?
function Util.key(object)
    local address = Util.addr(object)
    if not address then
        return nil
    end
    return string.format("%x:%s", address, Util.nameof(object) or "?")
end

--- Length of a TArray or Lua table, or 0 if it cannot be read.
---@param array any
---@return integer
function Util.len(array)
    return Util.safe(function()
        return #array
    end) or 0
end

--- Copies a TArray into a plain Lua list, skipping elements that cannot be read.
---@param array any
---@return any[]
function Util.list(array)
    local items = {}
    for i = 1, Util.len(array) do
        local item = Util.safe(function()
            return array[i]
        end)
        if item ~= nil then
            items[#items + 1] = item
        end
    end
    return items
end

--- Reads a whole file, or returns nil if it cannot be opened.
---@param path string
---@return string?
function Util.read_file(path)
    local file = io.open(path, "r")
    if not file then
        return nil
    end
    local contents = file:read("a")
    file:close()
    return contents
end

--- Replaces a file's contents. Returns false if it cannot be opened.
---@param path string
---@param contents string
---@return boolean
function Util.write_file(path, contents)
    local file = io.open(path, "w")
    if not file then
        return false
    end
    file:write(contents)
    file:close()
    return true
end

--- Appends to a file. Returns false if it cannot be opened.
---@param path string
---@param contents string
---@return boolean
function Util.append_file(path, contents)
    local file = io.open(path, "a")
    if not file then
        return false
    end
    file:write(contents)
    file:close()
    return true
end

--- Removes leading and trailing whitespace.
---@param text string
---@return string
function Util.trim(text)
    return (text:gsub("^%s+", ""):gsub("%s+$", ""))
end

--- Returns a new table with overrides applied on top of base. Nested tables are merged key by key.
---@param base table?
---@param overrides table?
---@return table
function Util.merge(base, overrides)
    local merged = {}
    for k, v in pairs(base or {}) do
        merged[k] = v
    end
    for k, v in pairs(overrides or {}) do
        if type(v) == "table" and type(merged[k]) == "table" then
            merged[k] = Util.merge(merged[k], v)
        else
            merged[k] = v
        end
    end
    return merged
end

return Util
