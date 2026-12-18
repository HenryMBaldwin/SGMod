local M = {}

function M.safe(fn, ...)
    local ok, r = pcall(fn, ...)
    if ok then return r end
    return nil
end

function M.valid(o)
    if o == nil then return false end
    local ok, r = pcall(function() return o:IsValid() end)
    return ok and r == true
end

function M.nameof(o)
    return M.safe(function() return o:GetFName():ToString() end)
end

function M.classname(o)
    return M.safe(function() return o:GetClass():GetFName():ToString() end)
end

function M.addr(o)
    return M.safe(function() return o:GetAddress() end)
end

-- Address plus FName, so an object reusing a freed address gets a new key.
function M.key(o)
    local a = M.addr(o)
    if not a then return nil end
    return string.format("%x:%s", a, M.nameof(o) or "?")
end

function M.len(arr)
    return M.safe(function() return #arr end) or 0
end

function M.list(arr)
    local out = {}
    for i = 1, M.len(arr) do
        local v = M.safe(function() return arr[i] end)
        if v ~= nil then out[#out + 1] = v end
    end
    return out
end

function M.read_file(path)
    local f = io.open(path, "r")
    if not f then return nil end
    local s = f:read("a")
    f:close()
    return s
end

function M.write_file(path, s)
    local f = io.open(path, "w")
    if not f then return false end
    f:write(s)
    f:close()
    return true
end

function M.append_file(path, s)
    local f = io.open(path, "a")
    if not f then return false end
    f:write(s)
    f:close()
    return true
end

function M.trim(s)
    return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

function M.merge(base, over)
    local out = {}
    for k, v in pairs(base or {}) do out[k] = v end
    for k, v in pairs(over or {}) do
        if type(v) == "table" and type(out[k]) == "table" then
            out[k] = M.merge(out[k], v)
        else
            out[k] = v
        end
    end
    return out
end

return M
