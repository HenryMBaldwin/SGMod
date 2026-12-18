---@meta

---@class UGA_OneHandedSword_Special_1_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Async Task'] UNG_PlayMontageAndWaitForEvent
---@field ConeHalfAngle float
---@field ConeLength float
---@field BlastDuration float
---@field MaxDamageMult double
---@field AoeDirection FVector
---@field Upgrade_DamageCone boolean
---@field ['Out Hits'] TArray<FHitResult>
---@field Montage UAnimMontage
---@field Upgrade_IntScaling boolean
---@field IntDamage double
local UGA_OneHandedSword_Special_1_C = {}

function UGA_OneHandedSword_Special_1_C:SetConeAngleAndDamage() end
---@param Avatar ANG_Character
function UGA_OneHandedSword_Special_1_C:GetDirection(Avatar) end
function UGA_OneHandedSword_Special_1_C:GetDebuffLevel() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_1_C:EventReceived_73565EE040820B70CAB4ADBDEB5658A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_1_C:OnCancelled_73565EE040820B70CAB4ADBDEB5658A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_1_C:OnInterrupted_73565EE040820B70CAB4ADBDEB5658A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_1_C:OnBlendOut_73565EE040820B70CAB4ADBDEB5658A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Special_1_C:OnCompleted_73565EE040820B70CAB4ADBDEB5658A7(EventTag, EventData) end
function UGA_OneHandedSword_Special_1_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_OneHandedSword_Special_1_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_OneHandedSword_Special_1_C:ExecuteUbergraph_GA_OneHandedSword_Special_1(EntryPoint) end


