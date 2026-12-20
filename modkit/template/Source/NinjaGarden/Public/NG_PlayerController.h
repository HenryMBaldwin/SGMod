#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "UObject/PrimaryAssetId.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "GameFramework/PlayerController.h"
#include "EnhancedInputSubsystemInterface.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "EForceFeedbackStrength.h"
#include "ETargetableDirection.h"
#include "NG_AbilitySystemInterface.h"
#include "NG_DamageDealtEventDelegateDelegate.h"
#include "NG_DamageEvent.h"
#include "NG_DamageReceivedEventDelegateDelegate.h"
#include "NG_FailedAbilityCooldownEventDelegateDelegate.h"
#include "NG_FailedAbilityEnergyCostEventDelegateDelegate.h"
#include "NG_FailedAbilityNumericEventDelegateDelegate.h"
#include "NG_LevelLoadingData.h"
#include "NG_MappingContextInterface.h"
#include "NG_OnDirectionalNavigateDelegate.h"
#include "NG_OnPlayerStateChangedDelegate.h"
#include "NG_OnShowAdvancedNumbersChangedDelegate.h"
#include "NG_ProgressionTagInterface.h"
#include "NG_TeamId.h"
#include "OnTeamIndexChangedDelegateDelegate.h"
#include "NG_PlayerController.generated.h"

class AActor;
class ANG_Character;
class ANG_GameState;
class ANG_PlayerCameraManager;
class ANG_PlayerState;
class ANG_Player_Character;
class APawn;
class APlayerState;
class UForceFeedbackEffect;
class UInputMappingContext;
class UNG_AbilitySystemComponent;
class UNG_GameplayAbility;
class UNG_HUDLayout;
class UNG_InputConfig;
class UNG_TargetComponent;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_PlayerController : public APlayerController, public ING_AbilitySystemInterface, public IGameplayTagAssetInterface, public ING_MappingContextInterface, public ING_ProgressionTagInterface {
    GENERATED_BODY()
public:
    virtual void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_DamageDealtEventDelegate OnDamageDealtEventDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_DamageReceivedEventDelegate OnDamageReceivedEventDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_FailedAbilityEnergyCostEventDelegate FailedAbilityEnergyCostEventDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_FailedAbilityCooldownEventDelegate FailedAbilityCooldownEventDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_FailedAbilityNumericEventDelegate FailedAbilityNumericEventDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerStateChanged OnPlayerStateChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnShowAdvancedNumbersChanged OnShowAdvancedNumbersChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ShowAdvancedNumbers;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnDirectionalNavigate OnDirectionalNavigate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool DrawLockOnDebug;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LockOnTargetSnapSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LockOnTargetMaxDistance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LockOnTargetNearHeightOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LockOnTargetFarHeightOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LockOnTargetHeightLerpDistance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DistanceToSearch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DistanceFromCameraToStartSearch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float WidthToSearch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HeightToSearch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_InputConfig* InputConfig;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputMappingContext* TargetLockedInputMapping;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TurnRateGamepad;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AutoControlRotateSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AutoControlRotateSpeedBoundingBoxLimit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AutoControlRotateSpeedBoundingBoxSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AutoControlRotateSpeedBoundingSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AutoControlRotateSpeedActiveScalar;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AutoRotateInterpSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<APawn> PreviouslyPossessedPawn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator DefaultControlRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UForceFeedbackEffect* ForceFeedbackLight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UForceFeedbackEffect* ForceFeedbackMedium;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UForceFeedbackEffect* ForceFeedbackHeavy;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bShouldCameraTrackTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_Player_Character* PlayerCharacter;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnTeamIndexChangedDelegate OnTeamChangedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    APlayerState* LastSeenPlayerState;
    
public:
    ANG_PlayerController(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopAllForceFeedback();
    
    UFUNCTION(BlueprintCallable)
    void SetLockOnTarget(UNG_TargetComponent* NewTarget);
    
    UFUNCTION(BlueprintCallable)
    void SetDefaultWeapon(FPrimaryAssetId Weapon);
    
    UFUNCTION(BlueprintCallable)
    void SetDefaultMushroom(FPrimaryAssetId Mushroom);
    
    UFUNCTION(BlueprintCallable)
    void SetDefaultClass(FPrimaryAssetId Class);
    
private:
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerSetLockOnTarget(UNG_TargetComponent* NewTarget);
    
public:
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerPlayerReady();
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerAttemptUnstuck();
    
    UFUNCTION(BlueprintCallable)
    void ResumeTrackingCameraMovement();
    
    UFUNCTION(BlueprintCallable)
    void PlayForceFeedback(EForceFeedbackStrength Strength);
    
    UFUNCTION(BlueprintCallable)
    void PauseTrackingCameraMovement();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayerStateChangedTeam(UObject* TeamAgent, int32 OldTeam, int32 NewTeam);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnEndSpectate();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnBeginSpectate();
    
private:
    UFUNCTION(BlueprintCallable)
    void HandleOnTargetableUpdate(AActor* OwningActor, bool IsTargetable);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_TargetComponent* GetTarget() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_PlayerState* GetNGPlayerState() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_Player_Character* GetNGPlayerCharacter() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_PlayerCameraManager* GetNGPlayerCameraManager() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_HUDLayout* GetNGHUD() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector2D GetMovementInputVector2D() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_GameState* GetGameState() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetDirectionalTargetableEnemies(TArray<UNG_TargetComponent*>& Targetables, ETargetableDirection Direction) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_TargetComponent* GetBestTargetableEnemy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_TargetComponent* GetBestDirectionalTargetable(const FVector2D& Direction) const;
    
    UFUNCTION(BlueprintCallable)
    void Disconnect();
    
    UFUNCTION(BlueprintCallable)
    void ClientPlayerReady();
    
    UFUNCTION(BlueprintCallable, Client, Unreliable)
    void Client_Cosmetic_RegisterDamageReceived(FNG_DamageEvent DamageReceived, AActor* SourceActor);
    
    UFUNCTION(BlueprintCallable, Client, Unreliable)
    void Client_Cosmetic_RegisterDamageDealt(FNG_DamageEvent DamageDealt, ANG_Character* TargetCharacter);
    
    UFUNCTION(BlueprintCallable, Client, Unreliable)
    void Client_Cosmetic_HealingReceived();
    
    UFUNCTION(BlueprintCallable)
    void BroadcastFailedAbilityNumeric(FGameplayTag AbilityTag, const UNG_GameplayAbility* Ability);
    
    UFUNCTION(BlueprintCallable)
    void AttemptUnstuck();
    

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
    
    UFUNCTION(BlueprintCallable)
    bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAnyMatchingGameplayTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);
    
protected:
    UFUNCTION(BlueprintCallable)
    FGameplayTagContainer BP_GetOwnedGameplayTags() const override PURE_VIRTUAL(BP_GetOwnedGameplayTags, return FGameplayTagContainer{};);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    void RemoveMappingContext(const UInputMappingContext* MappingContext, const FModifyContextOptions& Options) override PURE_VIRTUAL(RemoveMappingContext,);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    void AddMappingContext(const UInputMappingContext* MappingContext, int32 Priority, const FModifyContextOptions& Options) override PURE_VIRTUAL(AddMappingContext,);
    
    UFUNCTION(BlueprintCallable)
    bool HasMatchingProgressionTag(FGameplayTag TagToCheck, int32 Count) const override PURE_VIRTUAL(HasMatchingProgressionTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingProgressionTags(const FGameplayTagContainer& TagContainer, int32 Count) const override PURE_VIRTUAL(HasAnyMatchingProgressionTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingProgressionTags(const FGameplayTagContainer& TagContainer, int32 Count) const override PURE_VIRTUAL(HasAllMatchingProgressionTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    void GetOwnedProgressionTags(FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(GetOwnedProgressionTags,);
    
    UFUNCTION(BlueprintCallable)
    bool GetOwnedProgressionCount(FGameplayTag TagToCheck, int32& Count) const override PURE_VIRTUAL(GetOwnedProgressionCount, return false;);
    
};

