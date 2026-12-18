--- A JSON decoder for mod data files. Objects become tables, arrays become lists, null becomes nil.

local Json = {}

local ESCAPES = { ['"'] = '"', ["\\"] = "\\", ["/"] = "/", b = "\b", f = "\f", n = "\n", r = "\r", t = "\t" }

local Decoder = {}
Decoder.__index = Decoder

function Decoder:fail(message)
    local line = select(2, self.text:sub(1, self.position):gsub("\n", "")) + 1
    error({ json_error = string.format("line %d: %s", line, message) }, 0)
end

function Decoder:skip_space()
    self.position = self.text:find("[^ \t\r\n]", self.position) or #self.text + 1
end

function Decoder:peek()
    self:skip_space()
    return self.text:sub(self.position, self.position)
end

function Decoder:expect(character)
    if self:peek() ~= character then
        self:fail(string.format("expected %q", character))
    end
    self.position = self.position + 1
end

function Decoder:string()
    self:expect('"')
    local parts = {}
    while true do
        local start = self.position
        local stop = self.text:find('["\\%c]', start)
        if not stop then
            self:fail("unterminated string")
        end
        parts[#parts + 1] = self.text:sub(start, stop - 1)
        local character = self.text:sub(stop, stop)
        if character == '"' then
            self.position = stop + 1
            return table.concat(parts)
        elseif character == "\\" then
            local escape = self.text:sub(stop + 1, stop + 1)
            if ESCAPES[escape] then
                parts[#parts + 1] = ESCAPES[escape]
                self.position = stop + 2
            elseif escape == "u" then
                local hex = self.text:match("^%x%x%x%x", stop + 2)
                if not hex then
                    self:fail("bad \\u escape")
                end
                local code_point = tonumber(hex, 16)
                self.position = stop + 6
                local low = code_point >= 0xD800
                    and code_point <= 0xDBFF
                    and self.text:match("^\\u(%x%x%x%x)", self.position)
                if low then
                    code_point = 0x10000 + (code_point - 0xD800) * 0x400 + (tonumber(low, 16) - 0xDC00)
                    self.position = self.position + 6
                end
                parts[#parts + 1] = utf8.char(code_point)
            else
                self:fail("bad escape \\" .. escape)
            end
        else
            self:fail("control character in string")
        end
    end
end

function Decoder:number()
    local text = self.text:match("^-?%d+%.?%d*[eE]?[-+]?%d*", self.position)
    local value = text and math.tointeger(tonumber(text)) or (text and tonumber(text))
    if value == nil then
        self:fail("bad number")
    end
    self.position = self.position + #text
    return value
end

function Decoder:literal(word, value)
    if self.text:sub(self.position, self.position + #word - 1) ~= word then
        self:fail("unexpected character")
    end
    self.position = self.position + #word
    return value
end

function Decoder:value()
    local character = self:peek()
    if character == "{" then
        return self:object()
    elseif character == "[" then
        return self:array()
    elseif character == '"' then
        return self:string()
    elseif character == "-" or character:match("%d") then
        return self:number()
    elseif character == "t" then
        return self:literal("true", true)
    elseif character == "f" then
        return self:literal("false", false)
    elseif character == "n" then
        return self:literal("null", nil)
    elseif character == "" then
        self:fail("unexpected end of file")
    end
    self:fail(string.format("unexpected %q", character))
end

function Decoder:object()
    self:expect("{")
    local result = {}
    if self:peek() == "}" then
        self.position = self.position + 1
        return result
    end
    while true do
        if self:peek() ~= '"' then
            self:fail("expected a quoted key")
        end
        local key = self:string()
        self:expect(":")
        result[key] = self:value()
        local character = self:peek()
        self.position = self.position + 1
        if character == "}" then
            return result
        elseif character ~= "," then
            self:fail('expected "," or "}"')
        end
    end
end

function Decoder:array()
    self:expect("[")
    local result = {}
    if self:peek() == "]" then
        self.position = self.position + 1
        return result
    end
    while true do
        result[#result + 1] = self:value()
        local character = self:peek()
        self.position = self.position + 1
        if character == "]" then
            return result
        elseif character ~= "," then
            self:fail('expected "," or "]"')
        end
    end
end

--- Decodes a JSON document.
---@param text string
---@return any? value
---@return string? err Such as "line 3: expected \",\" or \"}\"".
function Json.decode(text)
    local decoder = setmetatable({ text = text, position = 1 }, Decoder)
    local ok, result = pcall(function()
        local value = decoder:value()
        if decoder:peek() ~= "" then
            decoder:fail("unexpected text after the document")
        end
        return value
    end)
    if ok then
        return result
    end
    if type(result) == "table" and result.json_error then
        return nil, result.json_error
    end
    error(result, 0)
end

return Json
