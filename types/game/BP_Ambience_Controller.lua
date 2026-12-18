---@meta

---@class ABP_Ambience_Controller_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SubmixOverrideVolume USubmixOverrideVolumeComponent
---@field SubmixSendVolume USubmixSendVolumeComponent
---@field AudioGameplayVolume UAudioGameplayVolumeComponent
---@field EditorOnlyCube UStaticMeshComponent
---@field Box UBoxComponent
---@field TriggerOnIntitialOverlap boolean
---@field AmbientSoundMap TMap<AAmbientSound, FName>
---@field ShowVolume boolean
---@field TriggerOnExit TMap<AAmbientSound, FName>
---@field LevelActorArray TMap<AActor, boolean>
---@field ['3DSoundMap'] TMap<AAmbientSound, boolean>
---@field OnExit3DSoundMap TMap<AAmbientSound, boolean>
---@field ['Fade Out Duration'] float
local ABP_Ambience_Controller_C = {}

function ABP_Ambience_Controller_C:UserConstructionScript() end
---@param ShouldTrigger boolean
function ABP_Ambience_Controller_C:AmbienceControllerTriggerSend(ShouldTrigger) end
function ABP_Ambience_Controller_C:ReceiveBeginPlay() end
---@param OtherActor AActor
function ABP_Ambience_Controller_C:ReceiveActorBeginOverlap(OtherActor) end
---@param Actor AActor
function ABP_Ambience_Controller_C:TryTriggerAudio(Actor) end
---@param OtherActor AActor
function ABP_Ambience_Controller_C:ReceiveActorEndOverlap(OtherActor) end
---@param EntryPoint int32
function ABP_Ambience_Controller_C:ExecuteUbergraph_BP_Ambience_Controller(EntryPoint) end


