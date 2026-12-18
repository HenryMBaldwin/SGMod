---@meta

---@class IAudioLinkBlueprintInterface : IInterface
local IAudioLinkBlueprintInterface = {}

function IAudioLinkBlueprintInterface:StopLink() end
---@param NewSound USoundBase
function IAudioLinkBlueprintInterface:SetLinkSound(NewSound) end
---@param StartTime float
function IAudioLinkBlueprintInterface:PlayLink(StartTime) end
function IAudioLinkBlueprintInterface:IsLinkPlaying() end


