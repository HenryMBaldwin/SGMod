---@meta

---@class UW_FloatingDamageNumber_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Retainer URetainerBox
---@field Damage UTextBlock
---@field FloatAndFadeAnimation UWidgetAnimation
---@field CritColor FLinearColor
---@field NormalColor FLinearColor
---@field CritDotColor FLinearColor
---@field NormalDotColor FLinearColor
---@field CritFontSize int32
---@field NormalFontSize int32
---@field SelectedColor FLinearColor
---@field SelectedFontSize int32
local UW_FloatingDamageNumber_C = {}

---@param InText FText
---@param Tags FGameplayTagContainer
function UW_FloatingDamageNumber_C:SetDamage(InText, Tags) end
function UW_FloatingDamageNumber_C:Construct() end
---@param EntryPoint int32
function UW_FloatingDamageNumber_C:ExecuteUbergraph_W_FloatingDamageNumber(EntryPoint) end


