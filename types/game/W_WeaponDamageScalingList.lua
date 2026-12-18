---@meta

---@class UW_WeaponDamageScalingList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Soul UW_WeaponDamageScalingItem_C
---@field ScrollBox_188 UScrollBox
---@field Sanguine UW_WeaponDamageScalingItem_C
---@field Physical UW_WeaponDamageScalingItem_C
---@field Lightning UW_WeaponDamageScalingItem_C
---@field Image UImage
---@field Fire UW_WeaponDamageScalingItem_C
---@field BlockValue UCommonTextBlock
---@field BlockEnergyValue UCommonTextBlock
---@field Blight UW_WeaponDamageScalingItem_C
---@field AddedPaddingBox USizeBox
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field MessageTask UNG_AsyncAction_ListenForMessage
---@field HoveredAttribute FGameplayAttribute
---@field PlayerState ANG_PlayerState
---@field WeaponOverride UNG_TreeItemAsset
---@field ClassOverride UNG_ClassAsset
---@field AddedLeftStatPadding double
local UW_WeaponDamageScalingList_C = {}

---@param NG_WeaponDamageStruct FNG_WeaponDamageStruct
---@param TotalBaseDmg double
function UW_WeaponDamageScalingList_C:CalculateTotalBaseDmg(NG_WeaponDamageStruct, TotalBaseDmg) end
function UW_WeaponDamageScalingList_C:UpdateDamage() end
---@param Weapon UNG_TreeItemAsset
function UW_WeaponDamageScalingList_C:OverrideWeapon(Weapon) end
---@param Channel FGameplayTag
---@param Attribute FGameplayAttribute
function UW_WeaponDamageScalingList_C:OnMessageReceived_80C89320480FA82D223DE48D398CEA4A(Channel, Attribute) end
---@param PlayerState ANG_PlayerState
function UW_WeaponDamageScalingList_C:OnPlayerStateReady_293EF0B2470747683B184684149A9D71(PlayerState) end
function UW_WeaponDamageScalingList_C:Construct() end
function UW_WeaponDamageScalingList_C:Destruct() end
---@param AttributeComponent UNG_PlayerAttributeComponent
---@param Stats FNG_PlayerStats
function UW_WeaponDamageScalingList_C:OnStatsUpdated(AttributeComponent, Stats) end
function UW_WeaponDamageScalingList_C:UpdateHoveredAttribute() end
---@param ClassOverride UNG_ClassAsset
function UW_WeaponDamageScalingList_C:SetClassOverride(ClassOverride) end
---@param IsDesignTime boolean
function UW_WeaponDamageScalingList_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_WeaponDamageScalingList_C:ExecuteUbergraph_W_WeaponDamageScalingList(EntryPoint) end


