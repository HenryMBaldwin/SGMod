#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "ConversationTypes.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "GameFramework/Character.h"
#include "Engine/HitResult.h"
#include "GameplayCueInterface.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "GameplayTaskOwnerInterface.h"
#include "ENG_DeathState.h"
#include "NG_AbilitySet_GrantedHandles.h"
#include "NG_AbilitySystemInterface.h"
#include "NG_DamageEvent.h"
#include "NG_DeathStateEventInterface.h"
#include "NG_DeathStateStruct.h"
#include "NG_HitboxOverlapEventDelegateDelegate.h"
#include "NG_OnDeathStateChangedDelegate.h"
#include "NG_PlayerStats.h"
#include "NG_TeamId.h"
#include "OnTeamIndexChangedDelegateDelegate.h"
#include "Templates/SubclassOf.h"
#include "NG_Character.generated.h"

class AActor;
class ANG_PlayerState;
class UAnimMontage;
class UAnimSequence;
class UMotionWarpingComponent;
class UNG_AbilitySystemComponent;
class UNG_CharacterMovementComponent;
class UNG_ConversationParticipantComponent;
class UNG_FloatingDamageWidgetComponent;
class UNG_GameplayAbility;
class UNG_HitreactComponent;
class UNG_SharedAttributeComponent;
class UNG_TargetComponent;
class UNavigationInvokerComponent;
class UObject;
class UPrimitiveComponent;
class USoundBase;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Character : public ACharacter, public ING_AbilitySystemInterface, public IGameplayCueInterface, public IGameplayTagAssetInterface, public IGameplayTaskOwnerInterface, public ING_DeathStateEventInterface {
    GENERATED_BODY()
public:
    virtual void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnDeathStateChanged OnDeathStateChangedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    bool ShouldTriggerOnDeathEvents;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMotionWarpingComponent* MotionWarpingComponent;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_HitboxOverlapEventDelegate OnHitboxBeginOverlapDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* StunMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* HitReactMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* BlockingHitReactMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* DeathMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* DeathPose;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<ANG_PlayerState*, float> TotalDamageContribution;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundBase* DeathSound;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UNG_TargetComponent*> TargetComponents;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText DisplayName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_HitreactComponent* HitreactComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_ConversationParticipantComponent* ConversationComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNavigationInvokerComponent* NavInvokerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_AbilitySet_GrantedHandles> GrantedAbilitySetHandles;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_FloatingDamageWidgetComponent> DamageNumberClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MovementSpeedTargetInterpSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TimeDilationTargetInterpSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SizeScaleTargetInterpSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_MyTeamID, meta=(AllowPrivateAccess=true))
    FNG_TeamId MyTeamID;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnTeamIndexChangedDelegate OnTeamChangedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DefaultJumpVelocity;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DefaultGravityScale;
    
public:
    ANG_Character(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    bool SafeTeleportTo(FVector Location, FRotator Rotation);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnTagRemoved(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnTagGranted(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnScaleChanged(float NewScale);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnRep_MyTeamID(FNG_TeamId OldTeamID);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnHitboxBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState);
    
    UFUNCTION(BlueprintCallable)
    void OnConversationUpdated(const FClientConversationMessagePayload& Message);
    
    UFUNCTION(BlueprintCallable)
    void OnConversationStatusChanged(bool Started);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnControllerChangedTeam(UObject* TeamAgent, int32 OldTeam, int32 NewTeam);
    
public:
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void Multicast_SetWarpTarget(FName Target, FVector TargetLocation);
    
    UFUNCTION(BlueprintCallable)
    void KillCharacter(bool CountAsDeath);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_HandleDamageGameplayCues(ANG_PlayerState* Player, const FNG_DamageEvent& DamageDealt);
    
    UFUNCTION(BlueprintCallable)
    bool IsSummon();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsDeadOrDying() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsAlive() const;
    
    UFUNCTION(BlueprintCallable)
    void InternalOnTimeDilationChange(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor);
    
    UFUNCTION(BlueprintCallable)
    void InternalOnSizeScaleChange(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor);
    
    UFUNCTION(BlueprintCallable)
    void InternalOnRotationRateChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor);
    
    UFUNCTION(BlueprintCallable)
    void InternalOnMovementSpeedChange(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor);
    
    UFUNCTION(BlueprintCallable)
    void InternalOnHealthChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor);
    
    UFUNCTION(BlueprintCallable)
    void InternalOnEnergyChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSwiftness(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetStrength(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetStamina(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetResilience(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable)
    FNG_PlayerStats GetPlayerAttributes();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_CharacterMovementComponent* GetNGMovementComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetLuck(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetIntelligence(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetFinesse(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetFaith(bool UseInstigatorIfAvailable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ENG_DeathState GetDeathState() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetCurrentMovementSpeedScalar() const;
    
    UFUNCTION(BlueprintCallable)
    UNG_ConversationParticipantComponent* GetConversationComponent();
    
    UFUNCTION(BlueprintCallable)
    void GetActiveAbilitiesWithTags(FGameplayTagContainer AbilityTags, TArray<UNG_GameplayAbility*>& ActiveAbilities);
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void CallClientJump();
    
    UFUNCTION(BlueprintCallable)
    bool ActivateAbilitiesWithTags(FGameplayTagContainer AbilityTags, bool bAllowRemoteActivation);
    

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

