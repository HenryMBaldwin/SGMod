---@meta

---@class ABP_Prayer_Statue_Group_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Statue1 UChildActorComponent
---@field Statue2 UChildActorComponent
---@field DefaultSceneRoot USceneComponent
---@field UsedPrayerTags FGameplayTagContainer
---@field TotalPrayerCount int32
---@field PrayerTags TArray<FGameplayTag>
---@field AvailableTags TArray<FGameplayTag>
---@field ProgressionCountMap TMap<FGameplayTag, int32>
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field OverrideTag_Statue1 FGameplayTag
---@field OverrideTag_Statue2 FGameplayTag
---@field DisableSecondStatue boolean
---@field UsedByPlayers TArray<FStruct_PrayerHistory>
local ABP_Prayer_Statue_Group_C = {}

function ABP_Prayer_Statue_Group_C:OnRep_UsedByPlayers() end
---@param Statue ABP_Prayer_Statue_C
function ABP_Prayer_Statue_Group_C:HandleStatueSelected(Statue) end
---@param ChildActor UChildActorComponent
function ABP_Prayer_Statue_Group_C:SetupStatue(ChildActor) end
---@param PlayerState ANG_PlayerState
function ABP_Prayer_Statue_Group_C:OnPlayerStateReady_097AE4A74C80B2178EE644978074B010(PlayerState) end
function ABP_Prayer_Statue_Group_C:ReceiveBeginPlay() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Prayer_Statue_Group_C:ReceiveEndPlay(EndPlayReason) end
function ABP_Prayer_Statue_Group_C:OnUsedByPlayersUpdated() end
---@param Statue ABP_Prayer_Statue_C
function ABP_Prayer_Statue_Group_C:SetHasBeenUsed(Statue) end
---@param EntryPoint int32
function ABP_Prayer_Statue_Group_C:ExecuteUbergraph_BP_Prayer_Statue_Group(EntryPoint) end


