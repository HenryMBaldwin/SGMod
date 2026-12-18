---@meta

---@class ABP_Foliage_Zone_Audio_Controller_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Capsule UCapsuleComponent
---@field FoliageAudio UAudioComponent
---@field Character ANG_Player_Character
---@field TickTimer FTimerHandle
local ABP_Foliage_Zone_Audio_Controller_C = {}

---@param OtherActor AActor
function ABP_Foliage_Zone_Audio_Controller_C:ReceiveActorBeginOverlap(OtherActor) end
function ABP_Foliage_Zone_Audio_Controller_C:UpdateAudioParameter() end
---@param OtherActor AActor
function ABP_Foliage_Zone_Audio_Controller_C:ReceiveActorEndOverlap(OtherActor) end
---@param EntryPoint int32
function ABP_Foliage_Zone_Audio_Controller_C:ExecuteUbergraph_BP_Foliage_Zone_Audio_Controller(EntryPoint) end


