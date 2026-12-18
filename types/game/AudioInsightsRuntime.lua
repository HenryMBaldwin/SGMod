---@meta

---@class UAudioInsightsBlueprintLibrary : UBlueprintFunctionLibrary
local UAudioInsightsBlueprintLibrary = {}

---@param WorldContextObject UObject
---@param EventName FString
---@param AudioComponent UAudioComponent
function UAudioInsightsBlueprintLibrary:LogAudioInsightsEventForAudioComponent(WorldContextObject, EventName, AudioComponent) end
---@param WorldContextObject UObject
---@param EventName FString
---@param SoundAsset USoundBase
---@param Actor AActor
function UAudioInsightsBlueprintLibrary:LogAudioInsightsEvent(WorldContextObject, EventName, SoundAsset, Actor) end


