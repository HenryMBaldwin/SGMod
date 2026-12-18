---@meta

---@class UW_Enemy_HealthBar_Debuff_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox_12 USizeBox
---@field Icon UCommonLazyImage
---@field CountText UTextBlock
---@field EffectTag FGameplayTag
---@field ShowCount boolean
---@field EffectToIcon TMap<FGameplayTag, TSoftObjectPtr<UTexture2D>>
---@field Count int32
---@field Size FVector2D
local UW_Enemy_HealthBar_Debuff_C = {}

---@param IsDesignTime boolean
function UW_Enemy_HealthBar_Debuff_C:PreConstruct(IsDesignTime) end
---@param Data FNG_ReplicatedStackCount
function UW_Enemy_HealthBar_Debuff_C:Update(Data) end
---@param EntryPoint int32
function UW_Enemy_HealthBar_Debuff_C:ExecuteUbergraph_W_Enemy_HealthBar_Debuff(EntryPoint) end


