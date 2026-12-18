---@meta

---@class UWC_FloatingDamageComponent_C : UNG_FloatingDamageWidgetComponent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Duration float
local UWC_FloatingDamageComponent_C = {}

---@param Damage float
---@param Tags FGameplayTagContainer
function UWC_FloatingDamageComponent_C:SetDamageText(Damage, Tags) end
---@param EntryPoint int32
function UWC_FloatingDamageComponent_C:ExecuteUbergraph_WC_FloatingDamageComponent(EntryPoint) end


