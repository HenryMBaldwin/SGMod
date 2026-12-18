---@meta

---@class UW_SubStatsList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Soul_Res UW_AttributeListItem_C
---@field Soul_Damage UW_AttributeListItem_C
---@field ProcChance UW_AttributeListItem_C
---@field Physical_Res UW_AttributeListItem_C
---@field Physical_Damage UW_AttributeListItem_C
---@field MaxHealth UW_AttributeListItem_C
---@field MaxEnergy UW_AttributeListItem_C
---@field Lightning_Res UW_AttributeListItem_C
---@field Lightning_Damage UW_AttributeListItem_C
---@field Items UVerticalBox
---@field Fire_Res UW_AttributeListItem_C
---@field Fire_Damage UW_AttributeListItem_C
---@field EnergyRegen UW_AttributeListItem_C
---@field CritChance_1 UW_AttributeListItem_C
---@field CritChance UW_AttributeListItem_C
---@field Blight_Res UW_AttributeListItem_C
---@field Blight_Damage UW_AttributeListItem_C
---@field Bleed_Res UW_AttributeListItem_C
---@field Bleed_Damage UW_AttributeListItem_C
---@field ShowDelta boolean
local UW_SubStatsList_C = {}

---@param IsDesignTime boolean
function UW_SubStatsList_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_SubStatsList_C:ExecuteUbergraph_W_SubStatsList(EntryPoint) end


