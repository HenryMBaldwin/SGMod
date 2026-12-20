#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "GameFramework/Actor.h"
#include "GameplayCueInterface.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "ENG_TeamId.h"
#include "NG_AbilitySet_GrantedHandles.h"
#include "NG_AbilitySystemInterface.h"
#include "NG_DeathStateEventInterface.h"
#include "NG_DeathStateStruct.h"
#include "NG_TeamId.h"
#include "OnTeamIndexChangedDelegateDelegate.h"
#include "NG_AbilityActor.generated.h"

class ANG_AbilityActor;
class UNG_AbilitySet;
class UNG_AbilitySystemComponent;
class UNG_SharedAttributeComponent;
class UNG_SharedAttributeSet;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_AbilityActor : public AActor, public ING_AbilitySystemInterface, public IGameplayCueInterface, public IGameplayTagAssetInterface, public ING_DeathStateEventInterface {
    GENERATED_BODY()
public:
    virtual void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DeathDuration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_TeamId EDefaultTeamId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxHealth;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* AbilitySystemComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnTeamIndexChangedDelegate OnTeamChangedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_TeamId MyTeamID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_AbilitySet* AbilitySet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<FNG_AbilitySet_GrantedHandles> GrantedAbilitySetHandles;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_SharedAttributeComponent* AttributeComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_SharedAttributeSet* SharedAttributeSet;
    
public:
    ANG_AbilityActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void RemoveAfterDeath();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnDeathStarted(ANG_AbilityActor* AbilityActor, FNG_DeathStateStruct DeathState);
    

    // Fix for true pure virtual functions not being implemented
    UFUNCTION(BlueprintCallable)
    void SetTeamId(const FNG_TeamId& TeamID) override PURE_VIRTUAL(SetTeamId,);
    
    UFUNCTION(BlueprintCallable)
    FNG_TeamId GetTeamId() const override PURE_VIRTUAL(GetTeamId, return FNG_TeamId{};);
    
    UFUNCTION(BlueprintCallable)
    TEnumAsByte<ETeamAttitude::Type> GetDefaultAttitudeTowardsPlayers() const override PURE_VIRTUAL(GetDefaultAttitudeTowardsPlayers, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    TEnumAsByte<ETeamAttitude::Type> GetAttitudeTowards(const AActor* Other) const override PURE_VIRTUAL(GetAttitudeTowards, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    UNG_AbilitySystemComponent* GetAbilitySystemComponent() const override PURE_VIRTUAL(GetAbilitySystemComponent, return NULL;);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    void ForwardGameplayCueToParent() override PURE_VIRTUAL(ForwardGameplayCueToParent,);
    
    UFUNCTION(BlueprintCallable)
    bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAnyMatchingGameplayTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);
    
protected:
    UFUNCTION(BlueprintCallable)
    FGameplayTagContainer BP_GetOwnedGameplayTags() const override PURE_VIRTUAL(BP_GetOwnedGameplayTags, return FGameplayTagContainer{};);
    
};

