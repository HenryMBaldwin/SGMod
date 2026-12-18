---@meta

---@class ABP_Player_Character_C : ANG_Player_Character
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FluidSimulationComponent UBP_FluidSimulation_C
---@field CharacterHighLight UNG_DirectionalLightComponent
---@field CharacterSelfEmittingLight UPointLightComponent
---@field NG_PlayerName UNG_PlayerNameComponent
---@field SkinnedDecalSampler USkinnedDecalSampler
---@field OutlineBoundingBox UStaticMeshComponent
---@field ReviveAbilityTags FGameplayTagContainer
---@field ReviveDuration double
---@field ReviveAddedDuration double
---@field CommitToCurrentTargetLocation boolean
---@field HasFluidSandMeshes boolean
---@field FootstepParams UInitialActiveSoundParams
---@field DeathPing ABP_Ping_Actor_C
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field WaitWasHit UAbilityAsync_WaitGameplayEvent
local ABP_Player_Character_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Player_Character_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param Target UNG_AbilitySystemComponent
---@param StackCount int32
function ABP_Player_Character_C:GetPlayerDownedTagCount(Target, StackCount) end
---@param EventData FGameplayEventData
function ABP_Player_Character_C:OnUseUtility(EventData) end
---@param Entered boolean
function ABP_Player_Character_C:HandleWater(Entered) end
function ABP_Player_Character_C:TrySpawnDeathPing() end
---@param GameplayEventData FGameplayEventData
function ABP_Player_Character_C:ServerHandleWasHit(GameplayEventData) end
---@param DamageReceived FNG_DamageEvent
function ABP_Player_Character_C:HandleDamageReceived(DamageReceived) end
---@param Enable boolean
function ABP_Player_Character_C:InitSandSimulation(Enable) end
function ABP_Player_Character_C:UserConstructionScript() end
---@param Payload FGameplayEventData
function ABP_Player_Character_C:EventReceived_A7B4D5F1465D9042340E00A4801A9D8B(Payload) end
---@param PlayerState ANG_PlayerState
function ABP_Player_Character_C:OnPlayerStateReady_2B9360064208A67596BC45A89C40F63E(PlayerState) end
---@param Payload FGameplayEventData
function ABP_Player_Character_C:EventReceived_ED24B1D044BC8166FE149793210C4287(Payload) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Player_Character_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Player_Character_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
function ABP_Player_Character_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_Player_Character_C:ReceiveTick(DeltaSeconds) end
---@param FollowComponent boolean
---@param RootMotionModifier URootMotionModifier
function ABP_Player_Character_C:InitMotionWarpingData(FollowComponent, RootMotionModifier) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:CancelInteraction(InteractionComponent) end
---@param WarpTargetName FName
---@param TargetLocation FVector
function ABP_Player_Character_C:MulticastMotionWarpTarget(WarpTargetName, TargetLocation) end
---@param WeaponActorIndexesToActivate TArray<int32>
---@param IsCrit boolean
---@param Duration double
function ABP_Player_Character_C:BeginAttack(WeaponActorIndexesToActivate, IsCrit, Duration) end
---@param WeaponActorIndexesToActivate TArray<int32>
function ABP_Player_Character_C:EndAttack(WeaponActorIndexesToActivate) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Player_Character_C:PostInteract(InteractingActor, InteractionComponent) end
---@param Location FVector
---@param Normal FVector
---@param Type ENG_FootstepType
---@param PhysMaterial UPhysicalMaterial
function ABP_Player_Character_C:OnFootstep(Location, Normal, Type, PhysMaterial) end
---@param NewScale float
function ABP_Player_Character_C:OnScaleChanged(NewScale) end
function ABP_Player_Character_C:ReceiveRestarted() end
---@param DamageReceived FNG_DamageEvent
---@param SourceActor AActor
function ABP_Player_Character_C:OnDamageReceivedEventDelegate_Event(DamageReceived, SourceActor) end
---@param EnableNinjaFluid boolean
function ABP_Player_Character_C:OnEnableNinjaFluidChanged_Event(EnableNinjaFluid) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Player_Character_C:ReceiveEndPlay(EndPlayReason) end
---@param CurrentLevel FNG_LevelLoadingData
---@param NextLevel FNG_LevelLoadingData
function ABP_Player_Character_C:OnLevelPreLoad_Event(CurrentLevel, NextLevel) end
---@param CurrentLevel FNG_LevelLoadingData
function ABP_Player_Character_C:OnLevelPostLoad_Event(CurrentLevel) end
---@param OldState FNG_DeathStateStruct
---@param NewState FNG_DeathStateStruct
function ABP_Player_Character_C:OnDeathStateChanged(OldState, NewState) end
---@param NewController AController
function ABP_Player_Character_C:ReceivePossessed(NewController) end
---@param OldController AController
function ABP_Player_Character_C:ReceiveUnpossessed(OldController) end
---@param Tag FGameplayTag
function ABP_Player_Character_C:OnTagGranted(Tag) end
---@param Tag FGameplayTag
function ABP_Player_Character_C:OnTagRemoved(Tag) end
---@param EntryPoint int32
function ABP_Player_Character_C:ExecuteUbergraph_BP_Player_Character(EntryPoint) end


