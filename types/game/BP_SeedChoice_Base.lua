---@meta

---@class ABP_SeedChoice_Base_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Sphere USphereComponent
---@field AudioTriggerBox UBoxComponent
---@field InteractableCollider UBoxComponent
---@field Arrow UArrowComponent
---@field Root USceneComponent
---@field NumberOfItems int32
---@field ChestCost int32
---@field LootList TArray<UNG_ItemAsset>
---@field CanBeInteractedWith boolean
---@field FullGlowValue float
---@field SelectedItemMesh USkeletalMeshComponent
---@field ['Item Type Tag'] FGameplayTag
---@field ItemAssets TArray<UNG_ItemAsset>
---@field ReplicatedItemAssets TArray<UNG_ItemAsset>
---@field Items TArray<FNG_ShopItem>
---@field UserWidget UCommonActivatableWidget
---@field FathersFavor boolean
---@field HasSelectedSeed boolean
---@field FlowerAnimTime double
---@field DroneAudio UAudioComponent
---@field IsLocalControl boolean
---@field PlayerRerollData TArray<FStruct_PlayerRerollCost>
---@field ContainsLegendary boolean
---@field PlayerStateRef ANG_PlayerState
---@field UpgradesOnly boolean
---@field UsedByPlayers TArray<FUniqueNetIdRepl>
local ABP_SeedChoice_Base_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_SeedChoice_Base_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_SeedChoice_Base_C:OnRep_UsedByPlayers() end
---@param AvailableUpgradesArray TArray<UNG_ItemAsset>
---@param RandomUpgradeItem UNG_ItemAsset
function ABP_SeedChoice_Base_C:GetUpgradeItems(AvailableUpgradesArray, RandomUpgradeItem) end
---@param Player_State APlayerState
---@param Cost int32
function ABP_SeedChoice_Base_C:GetRerollCost(Player_State, Cost) end
---@param Player_State APlayerState
function ABP_SeedChoice_Base_C:IncreaseRerollCost(Player_State) end
---@param Player_State APlayerState
---@param Return boolean
function ABP_SeedChoice_Base_C:HasRerollData(Player_State, Return) end
function ABP_SeedChoice_Base_C:SetupItems() end
function ABP_SeedChoice_Base_C:GenerateLootList() end
---@param ItemIndex int32
---@param ItemDataAsset UNG_ItemAsset
---@param Success boolean
function ABP_SeedChoice_Base_C:GetLootableItem(ItemIndex, ItemDataAsset, Success) end
---@param UserWidget UCommonActivatableWidget
function ABP_SeedChoice_Base_C:AfterPush_8E66B36C4858141888A05FBA1B67B88C(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_SeedChoice_Base_C:BeforePush_8E66B36C4858141888A05FBA1B67B88C(UserWidget) end
---@param PlayerState ANG_PlayerState
function ABP_SeedChoice_Base_C:OnPlayerStateReady_729A3B5B41B9C54D157A289EAC6D0948(PlayerState) end
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_SeedChoice_Base_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_SeedChoice_Base_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
function ABP_SeedChoice_Base_C:ReceiveBeginPlay() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_SeedChoice_Base_C:PostInteract(InteractingActor, InteractionComponent) end
---@param PlayerState ANG_PlayerState
function ABP_SeedChoice_Base_C:ServerTryRerollItems(PlayerState) end
---@param PlayerState ANG_PlayerState
function ABP_SeedChoice_Base_C:MulticastRerollItems(PlayerState) end
---@param Index int32
---@param Controller AController
function ABP_SeedChoice_Base_C:OnSelected(Index, Controller) end
function ABP_SeedChoice_Base_C:BP_OnWidgetDeactivated_Event() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_SeedChoice_Base_C:BndEvt__BP_SeedChoice_2_AudioTriggerBox_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_SeedChoice_Base_C:BndEvt__BP_SeedChoice_2_AudioTriggerBox_K2Node_ComponentBoundEvent_1_ComponentEndOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
function ABP_SeedChoice_Base_C:OnSelected_LocalVisuals() end
function ABP_SeedChoice_Base_C:SetHasBeenUsed() end
function ABP_SeedChoice_Base_C:OnUsedByPlayersUpdated() end
---@param EntryPoint int32
function ABP_SeedChoice_Base_C:ExecuteUbergraph_BP_SeedChoice_Base(EntryPoint) end


