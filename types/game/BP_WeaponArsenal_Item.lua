---@meta

---@class ABP_WeaponArsenal_Item_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Niagara UNiagaraComponent
---@field Arrow UArrowComponent
---@field PositionBox UBoxComponent
---@field Box UBoxComponent
---@field DefaultSceneRoot USceneComponent
---@field Weapon UNG_TreeItemAsset
---@field IsUnlocked boolean
---@field DemoUnavailable boolean
local ABP_WeaponArsenal_Item_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_WeaponArsenal_Item_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_WeaponArsenal_Item_C:UpdateMeshVisibility() end
---@param PlayerState ANG_PlayerState
function ABP_WeaponArsenal_Item_C:OnPlayerStateReady_7D005A8040990591AAD30186752A7ED7(PlayerState) end
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_WeaponArsenal_Item_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_WeaponArsenal_Item_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
function ABP_WeaponArsenal_Item_C:ReceiveBeginPlay() end
---@param IsUnlocked boolean
function ABP_WeaponArsenal_Item_C:SetIsUnlocked(IsUnlocked) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_WeaponArsenal_Item_C:PostInteract(InteractingActor, InteractionComponent) end
---@param EntryPoint int32
function ABP_WeaponArsenal_Item_C:ExecuteUbergraph_BP_WeaponArsenal_Item(EntryPoint) end


