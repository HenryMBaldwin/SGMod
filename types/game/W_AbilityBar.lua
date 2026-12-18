---@meta

---@class UW_AbilityBar_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Utility UW_AbilityBar_Item_C
---@field Special UW_AbilityBar_Item_C
---@field Secondary UW_AbilityBar_Item_C
---@field heal UW_AbilityBar_Item_C
---@field MovementCDDuration double
---@field MovementCDTimeLeft double
---@field SecondaryCDDuration double
---@field SecondaryCDTimeLeft double
---@field SpecialCDDuration double
---@field SpecialCDTimeLeft double
---@field UtilityCDDuration double
---@field UtilityCDTimeLeft double
---@field ASC UNG_AbilitySystemComponent
---@field PlayerController ANG_PlayerController
local UW_AbilityBar_C = {}

---@param Selection FGameplayTag
function UW_AbilityBar_C:FlashAbilityRim(Selection) end
---@param Ability UNG_GameplayAbility
function UW_AbilityBar_C:FailedAbilityCooldown(Ability) end
function UW_AbilityBar_C:Destruct() end
function UW_AbilityBar_C:Construct() end
---@param Show boolean
function UW_AbilityBar_C:ToggleInputIcons(Show) end
---@param ShowText boolean
function UW_AbilityBar_C:ToggleHelpText(ShowText) end
---@param IsEnabled boolean
function UW_AbilityBar_C:OnShowInputIconsChanged_Event(IsEnabled) end
---@param AbilityTag FGameplayTag
---@param Ability UNG_GameplayAbility
function UW_AbilityBar_C:FailedAbilityNumericEventDelegate_Event(AbilityTag, Ability) end
---@param EntryPoint int32
function UW_AbilityBar_C:ExecuteUbergraph_W_AbilityBar(EntryPoint) end


