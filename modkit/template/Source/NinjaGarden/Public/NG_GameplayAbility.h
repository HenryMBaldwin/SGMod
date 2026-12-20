#pragma once
#include "CoreMinimal.h"
#include "ActiveGameplayEffectHandle.h"
#include "Abilities/GameplayAbilityTargetDataFilter.h"
#include "Abilities/GameplayAbility.h"
#include "GameplayAbilitySpecHandle.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "GameplayEffectTypes.h"
#include "GameplayEffectTypes.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "ENG_AbilityActivationPolicy.h"
#include "ENG_CommitOrEnd.h"
#include "ENG_IsValid.h"
#include "NG_AbilityHit.h"
#include "Templates/SubclassOf.h"
#include "NG_GameplayAbility.generated.h"

class AActor;
class ANG_Character;
class UGameplayEffect;
class UNG_AbilitySystemComponent;
class UNG_GameplayAbility;

UCLASS(Blueprintable, HideDropdown)
class NINJAGARDEN_API UNG_GameplayAbility : public UGameplayAbility {
    GENERATED_BODY()
public:
    using UGameplayAbility::OnAvatarSet;
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag InputTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ShowNumeric;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Numeric;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_AbilityActivationPolicy ActivationPolicy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EnergyCost;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Charges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Cooldown;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AbilityFatigueReceivedMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer TempCooldownTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer DynamicTagContainer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    float ClientActivatedAbilityAt;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    float ActivatedAbilityAt;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer DynamicActivationOwnedTagContainer;
    
public:
    UNG_GameplayAbility();

    UFUNCTION(BlueprintCallable)
    void RegisterAbilityHit(UPARAM(Ref) FNG_AbilityHit& AbilityHit);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnAvatarSet();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnAbilityHit(FNG_AbilityHit AbilityHit);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnAbilityRemoved();
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnAbilityAdded();
    
public:
    UFUNCTION(BlueprintCallable)
    void K2_CommitOrEndAbility(ENG_CommitOrEnd& Branches);
    
    UFUNCTION(BlueprintCallable)
    TArray<FActiveGameplayEffectHandle> K2_ApplyGameplayEffectToFilteredTarget(const FGameplayAbilityTargetDataHandle& TargetData, const TSubclassOf<UGameplayEffect> GameplayEffectClass, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, const TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, const int32 GameplayEffectLevel, const int32 Stacks);
    
    UFUNCTION(BlueprintCallable)
    TArray<FActiveGameplayEffectHandle> K2_ApplyGameplayEffectSpecToFilteredTarget(const FGameplayEffectSpecHandle& EffectSpecHandle, const FGameplayAbilityTargetDataHandle& TargetData, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetRemainingChargesForActor(AActor* Actor, FGameplayTag InCooldownTag, TSubclassOf<UNG_GameplayAbility> AbilityClass);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_Character* GetNGCharacter() const;
    
    UFUNCTION(BlueprintCallable)
    static int32 GetMaxChargesForActor(AActor* Actor, TSubclassOf<UNG_GameplayAbility> AbilityClass);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FActiveGameplayEffectHandle GetGrantedByActiveGameplayEffectHandle() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetCooldown() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    float GetBaseEnergyCost(AActor* AvatarActor) const;
    
    UFUNCTION(BlueprintCallable)
    ANG_Character* GetAvatarAsCharacter(ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTagContainer GetActivationOwnedTags();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTagContainer GetAbilityTags();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_AbilitySystemComponent* GetAbilitySystemComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayAbilitySpecHandle GetAbilityHandle() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_GameplayAbility* GetAbilityCDO() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool EffectCausedByThisAbilityClass(const FGameplayEffectContextHandle& EffectContext) const;
    
    UFUNCTION(BlueprintCallable)
    void ClearDynamicTags();
    
    UFUNCTION(BlueprintCallable)
    bool ApplyAbilityEnergyCost(float BaseEnergyCost);
    
    UFUNCTION(BlueprintCallable)
    void AddSingleActivationOwnedTags(FGameplayTagContainer TagContainer);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayAbilityTargetDataHandle AbilityTargetDataFromOwner();
    
};

