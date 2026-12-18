---@meta

---@class ABP_Seed_ProcSummon_Actor_C : ABP_Enemy_Character_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_ProcSummon_Idle UNiagaraComponent
---@field Timeline_0_NewTrack_0_2089E6704F23EA377C7EB3BF25072673 float
---@field Timeline_0__Direction_2089E6704F23EA377C7EB3BF25072673 ETimelineDirection::Type
---@field Timeline_0 UTimelineComponent
---@field Timeline_NewTrack_0_CA3B16094BB9C1CFA09BCA8A4EF60CFA float
---@field Timeline__Direction_CA3B16094BB9C1CFA09BCA8A4EF60CFA ETimelineDirection::Type
---@field Timeline UTimelineComponent
---@field AddedDamage double
local ABP_Seed_ProcSummon_Actor_C = {}

function ABP_Seed_ProcSummon_Actor_C:Timeline__FinishedFunc() end
function ABP_Seed_ProcSummon_Actor_C:Timeline__UpdateFunc() end
function ABP_Seed_ProcSummon_Actor_C:Timeline_0__FinishedFunc() end
function ABP_Seed_ProcSummon_Actor_C:Timeline_0__UpdateFunc() end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function ABP_Seed_ProcSummon_Actor_C:K2_OnDeathStarted(NPC, DeathState) end
function ABP_Seed_ProcSummon_Actor_C:DissolveIn() end
function ABP_Seed_ProcSummon_Actor_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Seed_ProcSummon_Actor_C:ExecuteUbergraph_BP_Seed_ProcSummon_Actor(EntryPoint) end


