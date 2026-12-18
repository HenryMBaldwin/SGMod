local Util = {}

function Util.safe(fn, ...)
    local ok, result = pcall(fn, ...)
    if ok then
        return result
    end
    return nil
end

function Util.valid(object)
    if object == nil then
        return false
    end
    local ok, result = pcall(function()
        return object:IsValid()
    end)
    return ok and result == true
end

function Util.nameof(object)
    return Util.safe(function()
        return object:GetFName():ToString()
    end)
end

function Util.classname(object)
    return Util.safe(function()
        return object:GetClass():GetFName():ToString()
    end)
end

function Util.addr(object)
    return Util.safe(function()
        return object:GetAddress()
    end)
end

-- Address plus FName, so an object reusing a freed address gets a new key.
function Util.key(object)
    local address = Util.addr(object)
    if not address then
        return nil
    end
    return string.format("%x:%s", address, Util.nameof(object) or "?")
end

function Util.len(array)
    return Util.safe(function()
        return #array
    end) or 0
end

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

function Util.read_file(path)
    local file = io.open(path, "r")
    if not file then
        return nil
    end
    local contents = file:read("a")
    file:close()
    return contents
end

function Util.write_file(path, contents)
    local file = io.open(path, "w")
    if not file then
        return false
    end
    file:write(contents)
    file:close()
    return true
end

function Util.append_file(path, contents)
    local file = io.open(path, "a")
    if not file then
        return false
    end
    file:write(contents)
    file:close()
    return true
end

function Util.trim(text)
    return (text:gsub("^%s+", ""):gsub("%s+$", ""))
end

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
