---@meta

---@class ABP_Shop_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AudioTriggerBox UBoxComponent
---@field GlassBottleAudio UAudioComponent
---@field Sael_Hissing UAudioComponent
---@field FireAudio1 UAudioComponent
---@field FireAudio UAudioComponent
---@field SnakeMovementAudio UAudioComponent
---@field NS_Fire_Brazier1 UNiagaraComponent
---@field SM_Torch_01a1 UStaticMeshComponent
---@field PointLight UPointLightComponent
---@field Gasman_Bottle_022 UStaticMeshComponent
---@field Gasman_Bottle_021 UStaticMeshComponent
---@field Gasman_Bottle_01 UStaticMeshComponent
---@field Gasman_Bottle_02 UStaticMeshComponent
---@field NS_Fire_Brazier UNiagaraComponent
---@field Gasman_Bottle_020 UStaticMeshComponent
---@field Gasman_Bottle_019 UStaticMeshComponent
---@field Gasman_Bottle_018 UStaticMeshComponent
---@field Gasman_Bottle_017 UStaticMeshComponent
---@field Gasman_Bottle_016 UStaticMeshComponent
---@field Gasman_Bottle_015 UStaticMeshComponent
---@field Gasman_Bottle_014 UStaticMeshComponent
---@field Gasman_Bottle_013 UStaticMeshComponent
---@field Gasman_Bottle_012 UStaticMeshComponent
---@field Gasman_Bottle_011 UStaticMeshComponent
---@field Gasman_Bottle_010 UStaticMeshComponent
---@field Gasman_Bottle_09 UStaticMeshComponent
---@field Gasman_Bottle_08 UStaticMeshComponent
---@field Gasman_Bottle_07 UStaticMeshComponent
---@field Gasman_Bottle_06 UStaticMeshComponent
---@field Gasman_Bottle_05 UStaticMeshComponent
---@field Gasman_Bottle_04 UStaticMeshComponent
---@field Gasman_Bottle_03 UStaticMeshComponent
---@field SpotLight USpotLightComponent
---@field SM_Torch_01a UStaticMeshComponent
---@field Majin_Stool_02 UStaticMeshComponent
---@field SM_RolledBed UStaticMeshComponent
---@field Majin_Box_04 UStaticMeshComponent
---@field Majin_Box_03 UStaticMeshComponent
---@field SM_Imidera_Carpet_03 UStaticMeshComponent
---@field SM_Imidera_Carpet_01 UStaticMeshComponent
---@field SM_Imidera_Carpet_02 UStaticMeshComponent
---@field Barrel_2_MA_BS1 UStaticMeshComponent
---@field Basket_11_H_BS UStaticMeshComponent
---@field Barrel_2_MA_BS UStaticMeshComponent
---@field NGS_TithonusBirdwingM UNiagaraComponent
---@field Sael USkeletalMeshComponent
---@field NG_ConversationParticipant UNG_ConversationParticipantComponent
---@field InteractableCollider UBoxComponent
---@field Arrow UArrowComponent
---@field Root USceneComponent
---@field LocalPlayerController ANG_PlayerController
---@field PrePopulatedSeeds TArray<FNG_ShopItem>
---@field PrePopulatedWeeds TArray<FNG_ShopItem>
---@field PrePopulatedUtilities TArray<FNG_ShopItem>
---@field NrOfSeeds int32
---@field NrOfWeeds int32
---@field NrOfUtilities int32
---@field Items TArray<FNG_ShopItem>
---@field ShopWidget UCommonActivatableWidget
---@field DiscountRange_Min double
---@field DiscountRange_Max double
---@field CurrentNumberOfSeeds int32
---@field PlayerRerollData TArray<FStruct_PlayerRerollCost>
---@field AimOffsetTimer FTimerHandle
---@field DroneAudio UAudioComponent
---@field ContainsLegendary boolean
local ABP_Shop_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Shop_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param Player_State APlayerState
---@param Return boolean
function ABP_Shop_C:HasRerollData(Player_State, Return) end
---@param Player_State APlayerState
function ABP_Shop_C:IncreaseRerollCost(Player_State) end
---@param Player_State APlayerState
---@param Cost int32
function ABP_Shop_C:GetRerollCost(Player_State, Cost) end
function ABP_Shop_C:OnRep_PlayerRerollData() end
---@param PriceIn int32
---@param PriceOut int32
function ABP_Shop_C:GetDiscount(PriceIn, PriceOut) end
---@param ShopItem FNG_ShopItem
---@param Array TArray<FNG_ShopItem>
ABP_Shop_C['Remove Item'] = function(self, ShopItem, Array) end
---@param ItemTypeTag FGameplayTag
---@param PrePopulatedItems TArray<FNG_ShopItem>
---@param NrOfItems int32
function ABP_Shop_C:GenerateShopItems(ItemTypeTag, PrePopulatedItems, NrOfItems) end
---@param UserWidget UCommonActivatableWidget
function ABP_Shop_C:AfterPush_0F231A014AA2482FBCDF19B6BD33C88F(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_Shop_C:BeforePush_0F231A014AA2482FBCDF19B6BD33C88F(UserWidget) end
---@param Index int32
---@param Controller AController
function ABP_Shop_C:OnSelected(Index, Controller) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Shop_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Shop_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
function ABP_Shop_C:ReceiveBeginPlay() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Shop_C:PostInteract(InteractingActor, InteractionComponent) end
---@param ShopItem FNG_ShopItem
function ABP_Shop_C:RemoveItemFromShop(ShopItem) end
function ABP_Shop_C:BP_OnWidgetDeactivated_Event() end
function ABP_Shop_C:ReceiveDestroyed() end
---@param PlayerState APlayerState
function ABP_Shop_C:ServerTryReroll(PlayerState) end
---@param PlayerState APlayerState
function ABP_Shop_C:MulticastRerolled(PlayerState) end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
---@param ChoiceTags FGameplayTagContainer
function ABP_Shop_C:OnChoiceNodePickedByUser_Event(Player, EntryTag, ChoiceTags) end
function ABP_Shop_C:OnSeedPurchased() end
function ABP_Shop_C:OnRelicPurchased() end
function ABP_Shop_C:SetAimOffset() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_Shop_C:BndEvt__BP_Shop_AudioTriggerBox_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_Shop_C:BndEvt__BP_Shop_AudioTriggerBox_K2Node_ComponentBoundEvent_1_ComponentEndOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
---@param EntryPoint int32
function ABP_Shop_C:ExecuteUbergraph_BP_Shop(EntryPoint) end


