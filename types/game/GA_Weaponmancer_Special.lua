---@meta

---@class UGA_Weaponmancer_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Fatigue Damage Multiplier'] double
---@field ['Base Damage Multiplier'] float
---@field SummonRadius float
---@field SummonLocation FVector
---@field Montage UAnimMontage
---@field SummonRef ANG_NonPlayable_Character
---@field HPNormalized double
local UGA_Weaponmancer_Special_C = {}

---@param PlayerRef AActor
---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_Weaponmancer_Special_C:ApplyStats(PlayerRef, TargetData) end
---@param Actor AActor
---@param NG_WeaponDamageScaling FNG_WeaponDamageScaling
---@param Dmg double
function UGA_Weaponmancer_Special_C:GetDamageScaling(Actor, NG_WeaponDamageScaling, Dmg) end
---@param Avatar ANG_Character
function UGA_Weaponmancer_Special_C:GetSummonLocation(Avatar) end
function UGA_Weaponmancer_Special_C:GetSummonDuration() end
---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_Weaponmancer_Special_C:DealDamage(TargetData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Special_C:EventReceived_3C0FA90B4C9C64577B10AFA2D527D561(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Special_C:OnCancelled_3C0FA90B4C9C64577B10AFA2D527D561(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Special_C:OnInterrupted_3C0FA90B4C9C64577B10AFA2D527D561(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Special_C:OnBlendOut_3C0FA90B4C9C64577B10AFA2D527D561(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Special_C:OnCompleted_3C0FA90B4C9C64577B10AFA2D527D561(EventTag, EventData) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Weaponmancer_Special_C:DidNotSpawn_F1728146434A40D1C5CF198BAE1AD80A(Enemy) end
---@param Enemy ANG_NonPlayable_Character
function UGA_Weaponmancer_Special_C:Success_F1728146434A40D1C5CF198BAE1AD80A(Enemy) end
function UGA_Weaponmancer_Special_C:K2_ActivateAbility() end
---@param NPC ANG_NonPlayable_Character
---@param DeathState FNG_DeathStateStruct
function UGA_Weaponmancer_Special_C:SummonDead(NPC, DeathState) end
---@param EntryPoint int32
function UGA_Weaponmancer_Special_C:ExecuteUbergraph_GA_Weaponmancer_Special(EntryPoint) end


