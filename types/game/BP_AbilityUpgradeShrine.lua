---@meta

---@class ABP_AbilityUpgradeShrine_C : ABP_Interactable_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Anvil UStaticMeshComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field BlacksmithsHammer_02 USkeletalMeshComponent
---@field Arrow UArrowComponent
---@field SpotLight USpotLightComponent
---@field ['User Widget'] UCommonActivatableWidget
---@field WeaponUpgrades TArray<UNG_ItemAsset>
---@field Items TArray<FNG_ShopItem>
---@field DynamicAnvilMaterial UMaterialInstanceDynamic
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field Debug boolean
---@field IsUnlocked boolean
---@field WasEnabled boolean
---@field ['Reroll Cost'] int32
local ABP_AbilityUpgradeShrine_C = {}

function ABP_AbilityUpgradeShrine_C:HideAndMakeUnInteractable() end
function ABP_AbilityUpgradeShrine_C:CreateDynamicAnvilMaterial() end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_AbilityUpgradeShrine_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_AbilityUpgradeShrine_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param UserWidget UCommonActivatableWidget
function ABP_AbilityUpgradeShrine_C:AfterPush_CF328FEA4F629E02F92C579D690FA2C4(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_AbilityUpgradeShrine_C:BeforePush_CF328FEA4F629E02F92C579D690FA2C4(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_AbilityUpgradeShrine_C:AfterPush_72CC08514778983D18AF03B5EA2310C9(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_AbilityUpgradeShrine_C:BeforePush_72CC08514778983D18AF03B5EA2310C9(UserWidget) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_AbilityUpgradeShrine_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_AbilityUpgradeShrine_C:Disable() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_AbilityUpgradeShrine_C:ReceiveEndPlay(EndPlayReason) end
function ABP_AbilityUpgradeShrine_C:ReceiveBeginPlay() end
---@param Player ANG_PlayerState
function ABP_AbilityUpgradeShrine_C:RerollItems(Player) end
---@param PlayerState ANG_PlayerState
function ABP_AbilityUpgradeShrine_C:ServerTryRerollUpgrades(PlayerState) end
---@param PlayerState ANG_PlayerState
function ABP_AbilityUpgradeShrine_C:MulticastRerollUpgrades(PlayerState) end
---@param EntryPoint int32
function ABP_AbilityUpgradeShrine_C:ExecuteUbergraph_BP_AbilityUpgradeShrine(EntryPoint) end


