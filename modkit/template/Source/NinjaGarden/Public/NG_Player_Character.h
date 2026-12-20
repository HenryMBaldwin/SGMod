#pragma once
#include "CoreMinimal.h"
#include "Navigation/CrowdAgentInterface.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "Engine/HitResult.h"
#include "Engine/NetSerialization.h"
#include "EnhancedInputSubsystemInterface.h"
#include "GameplayEffect.h"
#include "ActiveGameplayEffectHandle.h"
#include "GameplayEffect.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "ENG_PlayerColor.h"
#include "NG_Character.h"
#include "NG_DamageEvent.h"
#include "NG_LevelLoadingData.h"
#include "NG_MappingContextInterface.h"
#include "NG_OnBuffAddedDelegate.h"
#include "NG_OnBuffRemovedDelegate.h"
#include "NG_OnColorChangedDelegate.h"
#include "NG_PawnMovementInterface.h"
#include "NG_PostProcessEffect.h"
#include "NG_ProgressionTagInterface.h"
#include "NG_Player_Character.generated.h"

class AActor;
class ANG_PlayerController;
class ANG_PlayerState;
class ANG_Player_Character;
class ANG_TreeWeaponActor;
class UAbilitySystemComponent;
class UCameraComponent;
class UCurveFloat;
class UInputMappingContext;
class ULandscapeComponent;
class UNG_CameraArmComponent;
class UNG_EnvironmentSimulationComponent;
class UNG_GlobalWindComponent;
class UNG_PlayerAttributeComponent;
class UNG_TreeInstanceBase;
class UPostProcessComponent;
class USceneComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Player_Character : public ANG_Character, public ICrowdAgentInterface, public ING_MappingContextInterface, public ING_ProgressionTagInterface, public ING_PawnMovementInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_CameraArmComponent* CameraArmComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCameraComponent* CameraComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_PlayerAttributeComponent* AttributeComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator LastInputLookAtRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector PreviouslyValidPosition;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TimeBetweenNavProjection;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_GlobalWindComponent* WindComponent;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnBuffAdded OnBuffAdded;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnBuffRemoved OnBuffRemoved;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_PostProcessEffect> PostProcessEffects;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ShouldCorrectCameraPitch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraPitchAutoCorrectionSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float WeaponHitStopDuration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UCurveFloat* WeaponHitStopCurve;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* CameraRootComponent;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnColorChanged OnColorChanged;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EndAbilityLocationCorrectionDelay;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_TreeInstanceBase* EquippedTreeInstance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<ULandscapeComponent*> FluidDrivenLandscapeComps;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float NinjaFluidTraceRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_EnvironmentSimulationComponent* EnvironmentSimulationComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPostProcessComponent* PostProcessComponent;
    
public:
    ANG_Player_Character(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopIgnoringServerLocationCorrection();
    
    UFUNCTION(BlueprintCallable)
    void StartWeaponHitStop();
    
    UFUNCTION(BlueprintCallable)
    void StartIgnoringServerLocationCorrection();
    
    UFUNCTION(BlueprintCallable)
    void SetPlayerColor(ENG_PlayerColor PlayerColor);
    
    UFUNCTION(BlueprintCallable)
    void Revive();
    
    UFUNCTION(BlueprintCallable)
    void Restore();
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnGameplayEffectRemoved(const FActiveGameplayEffect& Effect);
    
    UFUNCTION(BlueprintCallable)
    void OnDurationGameplayEffectGained(UAbilitySystemComponent* ASC, const FGameplayEffectSpec& EffectSpec, FActiveGameplayEffectHandle Handle);
    
public:
    UFUNCTION(BlueprintCallable)
    void HandleOnLanded(const FHitResult& Hit);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPostLoad(FNG_LevelLoadingData CurrentLevel);
    
private:
    UFUNCTION(BlueprintCallable)
    void HandleGainedOrLostIsMoving(FGameplayTag Tag, int32 StackCount);
    
    UFUNCTION(BlueprintCallable)
    void HandleGainedOrLostCannotBeHit(FGameplayTag Tag, int32 StackCount);
    
    UFUNCTION(BlueprintCallable)
    void HandleGainedOrLostAbilityTypeActive(FGameplayTag Tag, int32 StackCount);
    
public:
    UFUNCTION(BlueprintCallable)
    int32 GetStatFromTag(FGameplayTag StatTag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_PlayerState* GetNGPlayerState() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_PlayerController* GetNGPlayerController() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<ANG_TreeWeaponActor*> GetCurrentWeapons() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static ANG_Player_Character* GetCharacterFromPlayer(AActor* Player);
    
    UFUNCTION(BlueprintCallable, Client, Unreliable)
    void Cosmetic_Client_HandleHitDamageDealt(ANG_Character* Target, FNG_DamageEvent DamageEvent);
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void Client_HandleFullFatigue(FVector_NetQuantize SourceLocation, float FatigueReceived);
    

    // Fix for true pure virtual functions not being implemented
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

