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
function Util.name(object)
    return Util.safe(function()
        return object:GetFName():ToString()
    end)
end

--- The name of the object's class, or nil if it cannot be read.
---@param object any
---@return string?
function Util.class_name(object)
    return Util.safe(function()
        return object:GetClass():GetFName():ToString()
    end)
end

--- The object's memory address, or nil if it cannot be read.
---@param object any
---@return integer?
function Util.address(object)
    return Util.safe(function()
        return object:GetAddress()
    end)
end

--- Identity string for a live object, built from its address and FName.
---@param object any
---@return string?
function Util.identity(object)
    local address = Util.address(object)
    if not address then
        return nil
    end
    return string.format("%x:%s", address, Util.name(object) or "?")
end

--- Length of a TArray or Lua table, or 0 if it cannot be read.
---@param array any
---@return integer
function Util.length(array)
    return Util.safe(function()
        return #array
    end) or 0
end

--- Returns the value inside a UE4SS parameter wrapper, or the value itself if it is not wrapped.
---@param value any
---@return any
function Util.unwrap(value)
    if type(value) ~= "userdata" and type(value) ~= "table" then
        return value
    end
    local inner = Util.safe(function()
        return value:get()
    end)
    if inner ~= nil then
        return inner
    end
    return value
end

--- Copies a TArray into a plain Lua list, unwrapping elements and skipping any that cannot be read.
---@param array any
---@return any[]
function Util.list(array)
    local items = {}
    for i = 1, Util.length(array) do
        local item = Util.safe(function()
            return array[i]
        end)
        item = Util.unwrap(item)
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

--- Replaces a file's contents. Returns false, and why, if it cannot be opened, written or closed.
---@param path string
---@param contents string
---@return boolean ok
---@return string? err
function Util.write_file(path, contents)
    local file, open_error = io.open(path, "w")
    if not file then
        return false, open_error
    end
    local written, write_error = file:write(contents)
    local closed, close_error = file:close()
    if not written then
        return false, write_error
    end
    if not closed then
        return false, close_error
    end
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

--- Loads a Lua file that returns a table, with no access to globals.
--- Falls back to path .. ".tmp", left behind when save_table is interrupted after removing the old file.
---@param path string
---@return table? value Nil if the file is missing or invalid.
---@return string? err Why loading failed, when the file exists.
function Util.load_table(path)
    local contents = Util.read_file(path) or Util.read_file(path .. ".tmp")
    if not contents then
        return nil
    end
    local chunk, compile_error = load(contents, "@" .. path, "t", {})
    if not chunk then
        return nil, compile_error
    end
    local ok, value = pcall(chunk)
    if not ok then
        return nil, tostring(value)
    end
    if type(value) ~= "table" then
        return nil, path .. " must return a table"
    end
    return value
end

local function is_identifier(text)
    return type(text) == "string" and text:match("^[%a_][%w_]*$") ~= nil
end

local function serialize_value(value, indent)
    local value_type = type(value)
    if value_type == "string" then
        return string.format("%q", value)
    elseif value_type == "number" or value_type == "boolean" or value_type == "nil" then
        return tostring(value)
    elseif value_type ~= "table" then
        error("cannot save a " .. value_type)
    end
    local keys = {}
    for k in pairs(value) do
        local key_type = type(k)
        if key_type ~= "string" and key_type ~= "number" then
            error("cannot save a table key of type " .. key_type)
        end
        keys[#keys + 1] = k
    end
    table.sort(keys, function(a, b)
        if type(a) == type(b) then
            return a < b
        end
        return type(a) == "number"
    end)
    local inner = indent .. "    "
    local lines = { "{" }
    for _, k in ipairs(keys) do
        local key_text = is_identifier(k) and k or ("[" .. serialize_value(k, inner) .. "]")
        lines[#lines + 1] = inner .. key_text .. " = " .. serialize_value(value[k], inner) .. ","
    end
    lines[#lines + 1] = indent .. "}"
    return table.concat(lines, "\n")
end

--- Writes a table of strings, numbers, booleans and nested tables as a Lua file that returns it.
--- Writes path .. ".tmp" first, then replaces path with it, so a failed write leaves the old file intact.
---@param path string
---@param value table
---@return boolean ok
---@return string? err Why saving failed.
function Util.save_table(path, value)
    local ok, text = pcall(serialize_value, value, "")
    if not ok then
        return false, tostring(text)
    end
    local temporary = path .. ".tmp"
    local written, write_error = Util.write_file(temporary, "return " .. text .. "\n")
    if not written then
        os.remove(temporary)
        return false, "could not write " .. temporary .. ": " .. tostring(write_error)
    end
    -- Windows cannot rename over an existing file.
    os.remove(path)
    local renamed, rename_error = os.rename(temporary, path)
    if not renamed then
        return false, "could not rename " .. temporary .. ": " .. tostring(rename_error)
    end
    return true
end

return Util
