---@meta

---@class UW_AbilityBar_Item_C : UNG_AbilityItemWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NumericFlash UImage
---@field InputAction UNG_CommonActionWidget
---@field FlashBorder UBorder
---@field FillAmountBG UImage
---@field FillAmount UImage
---@field DynamicMaterial UImage
---@field OffCooldown UWidgetAnimation
---@field CooldownAnimation UWidgetAnimation
---@field Name FText
---@field FlashAlpha double
---@field NumericFlashAlpha double
---@field ASC UAbilitySystemComponent
---@field MappedAction UInputAction
---@field HasIcon boolean
---@field PlayerState ANG_PlayerState
---@field HasUtility boolean
---@field PreviousCharges int32
---@field IconTexture UTexture
---@field Material UMaterialInterface
---@field ForceShowHelp boolean
---@field ForceHideHelpText boolean
---@field PlayerStateWait UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field CanTick boolean
local UW_AbilityBar_Item_C = {}

---@param HasAbility boolean
UW_AbilityBar_Item_C['Has Ability'] = function(self, HasAbility) end
---@param Loaded UObject
function UW_AbilityBar_Item_C:OnLoaded_D19ACAC24C25B5DEB89172A953515718(Loaded) end
---@param PlayerState ANG_PlayerState
function UW_AbilityBar_Item_C:OnPlayerStateReady_FFC450484B2A4F9B38DDBB88BB1AB206(PlayerState) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_AbilityBar_Item_C:Tick(MyGeometry, InDeltaTime) end
function UW_AbilityBar_Item_C:Flash() end
function UW_AbilityBar_Item_C:Destruct() end
---@param ShowText boolean
function UW_AbilityBar_Item_C:ToggleHelpText(ShowText) end
---@param OwningActor ANG_PlayerState
---@param ItemAsset UNG_ItemAsset
---@param NewLevel int32
function UW_AbilityBar_Item_C:MulticastOnItemEquipped_Event(OwningActor, ItemAsset, NewLevel) end
function UW_AbilityBar_Item_C:Construct() end
---@param SoftIconRef TSoftObjectPtr<UObject>
function UW_AbilityBar_Item_C:SetAbilityIcon(SoftIconRef) end
---@param OwningActor ANG_PlayerState
---@param ItemAsset UNG_ItemAsset
---@param NewLevel int32
function UW_AbilityBar_Item_C:MulticastOnItemUnEquipped_Event(OwningActor, ItemAsset, NewLevel) end
---@param IsDesignTime boolean
function UW_AbilityBar_Item_C:PreConstruct(IsDesignTime) end
---@param CanTick boolean
function UW_AbilityBar_Item_C:InitMaterial(CanTick) end
---@param Show boolean
function UW_AbilityBar_Item_C:ToggleShowInputIcons(Show) end
---@param Numeric int32
function UW_AbilityBar_Item_C:OnNumericChanged(Numeric) end
---@param eVisibility ESlateVisibility
function UW_AbilityBar_Item_C:OnNumericVisibilityChanged(eVisibility) end
function UW_AbilityBar_Item_C:FlashNumeric() end
---@param EntryPoint int32
function UW_AbilityBar_Item_C:ExecuteUbergraph_W_AbilityBar_Item(EntryPoint) end


