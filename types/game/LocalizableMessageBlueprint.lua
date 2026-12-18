---@meta

---@class ULocalizableMessageLibrary : UBlueprintFunctionLibrary
local ULocalizableMessageLibrary = {}

---@param Message FLocalizableMessage
function ULocalizableMessageLibrary:Reset_LocalizableMessage(Message) end
---@param Message FLocalizableMessage
function ULocalizableMessageLibrary:IsEmpty_LocalizableMessage(Message) end
---@param A FLocalizableMessage
---@param B FLocalizableMessage
function ULocalizableMessageLibrary:EqualEqual_LocalizableMessage(A, B) end
---@param WorldContextObject UObject
---@param Message FLocalizableMessage
function ULocalizableMessageLibrary:Conv_LocalizableMessageToText(WorldContextObject, Message) end


