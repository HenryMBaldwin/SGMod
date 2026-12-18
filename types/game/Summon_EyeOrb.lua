---@meta

---@class ASummon_EyeOrb_C : ANG_NonPlayable_Character
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Audio UAudioComponent
---@field NS_Blessing_SoulConversion_BUFF UNiagaraComponent
---@field NG_StateTree UNG_StateTreeComponent
---@field Timeline_NewTrack_0_6CC7B1B74E00AA08D564AC927BDE78C9 float
---@field Timeline__Direction_6CC7B1B74E00AA08D564AC927BDE78C9 ETimelineDirection::Type
---@field Timeline UTimelineComponent
local ASummon_EyeOrb_C = {}

function ASummon_EyeOrb_C:Timeline__FinishedFunc() end
function ASummon_EyeOrb_C:Timeline__UpdateFunc() end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function ASummon_EyeOrb_C:K2_OnDeathStarted(NPC, DeathState) end
function ASummon_EyeOrb_C:UpdateParticle() end
---@param EntryPoint int32
function ASummon_EyeOrb_C:ExecuteUbergraph_Summon_EyeOrb(EntryPoint) end


