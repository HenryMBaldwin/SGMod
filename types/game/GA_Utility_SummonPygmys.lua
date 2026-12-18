---@meta

---@class UGA_Utility_SummonPygmys_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NumberOfSummons int32
---@field CompletedSummons int32
---@field HasActivated boolean
---@field Class_Commoners TArray<TSoftClassPtr<ANG_NonPlayable_Character>>
---@field Class_Basics TArray<TSoftClassPtr<ANG_NonPlayable_Character>>
local UGA_Utility_SummonPygmys_C = {}

---@param OutItem TSoftClassPtr<ANG_NonPlayable_Character>
function UGA_Utility_SummonPygmys_C:GetSummonClass(OutItem) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonPygmys_C:EventReceived_A3D6B3FE445EF6040EAA1E94C23BEC50(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonPygmys_C:OnCancelled_A3D6B3FE445EF6040EAA1E94C23BEC50(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonPygmys_C:OnInterrupted_A3D6B3FE445EF6040EAA1E94C23BEC50(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonPygmys_C:OnBlendOut_A3D6B3FE445EF6040EAA1E94C23BEC50(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_SummonPygmys_C:OnCompleted_A3D6B3FE445EF6040EAA1E94C23BEC50(EventTag, EventData) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Utility_SummonPygmys_C:DidNotSpawn_20B989D048115C2025E458A165EFF646(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Utility_SummonPygmys_C:Success_20B989D048115C2025E458A165EFF646(Enemy) end
---@param bWasCancelled boolean
function UGA_Utility_SummonPygmys_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_SummonPygmys_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Utility_SummonPygmys_C:ExecuteUbergraph_GA_Utility_SummonPygmys(EntryPoint) end


