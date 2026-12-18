---@meta

---@class UGA_SwordAndBoard_Special_Passive_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_SwordAndBoard_Special_Passive_C = {}

---@param Charge int32
function UGA_SwordAndBoard_Special_Passive_C:GetCharge(Charge) end
function UGA_SwordAndBoard_Special_Passive_C:ApplyCues() end
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Special_Passive_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_SwordAndBoard_Special_Passive_C:ExecuteUbergraph_GA_SwordAndBoard_Special_Passive(EntryPoint) end


