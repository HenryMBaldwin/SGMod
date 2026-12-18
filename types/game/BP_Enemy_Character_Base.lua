---@meta

---@class ABP_Enemy_Character_Base_C : ANG_Enemy_Character
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SkinnedDecalSampler USkinnedDecalSampler
---@field CrowdAggroRadius float
local ABP_Enemy_Character_Base_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Enemy_Character_Base_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param Entered boolean
function ABP_Enemy_Character_Base_C:HandleWater(Entered) end
---@param Location FVector
---@param Normal FVector
---@param Type ENG_FootstepType
---@param PhysMaterial UPhysicalMaterial
function ABP_Enemy_Character_Base_C:HandleFootstep(Location, Normal, Type, PhysMaterial) end
function ABP_Enemy_Character_Base_C:AlertNearbyEnemies() end
function ABP_Enemy_Character_Base_C:IfElitePlayEliteSound() end
function ABP_Enemy_Character_Base_C:TrySpawnLoot() end
function ABP_Enemy_Character_Base_C:GiveBloodToPlayers() end
function ABP_Enemy_Character_Base_C:SendOnKillEventToEligiblePlayers() end
function ABP_Enemy_Character_Base_C:UserConstructionScript() end
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:PostInteract(InteractingActor, InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Enemy_Character_Base_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Enemy_Character_Base_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_Enemy_Character_Base_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param Tag FGameplayTag
function ABP_Enemy_Character_Base_C:OnTagGranted(Tag) end
---@param FollowComponent boolean
---@param RootMotionModifier URootMotionModifier
function ABP_Enemy_Character_Base_C:InitMotionWarpingData(FollowComponent, RootMotionModifier) end
function ABP_Enemy_Character_Base_C:K2_OnRep_InCombat() end
---@param Location FVector
---@param Normal FVector
---@param Type ENG_FootstepType
---@param PhysMaterial UPhysicalMaterial
function ABP_Enemy_Character_Base_C:OnFootstep(Location, Normal, Type, PhysMaterial) end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function ABP_Enemy_Character_Base_C:K2_OnDeathStarted(NPC, DeathState) end
---@param Tag FGameplayTag
function ABP_Enemy_Character_Base_C:OnTagRemoved(Tag) end
---@param SkeletalMesh USkeletalMeshComponent
function ABP_Enemy_Character_Base_C:K2_OnMeshSuspended(SkeletalMesh) end
---@param EntryPoint int32
function ABP_Enemy_Character_Base_C:ExecuteUbergraph_BP_Enemy_Character_Base(EntryPoint) end


