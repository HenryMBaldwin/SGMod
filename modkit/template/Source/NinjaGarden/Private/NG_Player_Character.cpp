#include "NG_Player_Character.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=CameraComponent -FallbackName=CameraComponent
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=PostProcessComponent -FallbackName=PostProcessComponent
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=SceneComponent -FallbackName=SceneComponent
#include "NG_CameraArmComponent.h"
#include "NG_EnvironmentSimulationComponent.h"
#include "NG_GlobalWindComponent.h"
#include "NG_PlayerAttributeComponent.h"
#include "Engine/NetDriver.h"
#include "NG_Character.h"
#include "NG_PlayerController.h"
#include "NG_PlayerState.h"
#include "NG_TreeWeaponActor.h"
#include "AbilitySystemComponent.h"
#include "Camera/CameraComponent.h"
#include "Components/PostProcessComponent.h"
#include "Components/SceneComponent.h"

ANG_Player_Character::ANG_Player_Character(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bUseControllerRotationYaw = false;
    this->CameraArmComponent = CreateDefaultSubobject<UNG_CameraArmComponent>(TEXT("CameraArmComponent"));
    this->CameraComponent = CreateDefaultSubobject<UCameraComponent>(TEXT("CameraComponent"));
    this->AttributeComponent = CreateDefaultSubobject<UNG_PlayerAttributeComponent>(TEXT("AttributeComponent"));
    this->TimeBetweenNavProjection = 0.50f;
    this->WindComponent = CreateDefaultSubobject<UNG_GlobalWindComponent>(TEXT("WindComponent"));
    this->ShouldCorrectCameraPitch = false;
    this->CameraPitchAutoCorrectionSpeed = 0.55f;
    this->WeaponHitStopDuration = 0.50f;
    this->WeaponHitStopCurve = NULL;
    this->CameraRootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("CameraRootComponent"));
    this->EndAbilityLocationCorrectionDelay = 0.50f;
    this->EquippedTreeInstance = NULL;
    this->NinjaFluidTraceRadius = 100.00f;
    this->EnvironmentSimulationComponent = CreateDefaultSubobject<UNG_EnvironmentSimulationComponent>(TEXT("EnvironmentSimulationComponent"));
    this->PostProcessComponent = CreateDefaultSubobject<UPostProcessComponent>(TEXT("PostProcessComponent"));
    this->CameraArmComponent->SetupAttachment(CameraRootComponent);
    this->CameraComponent->SetupAttachment(CameraArmComponent);
}

void ANG_Player_Character::StopIgnoringServerLocationCorrection() {
}

void ANG_Player_Character::StartWeaponHitStop() {
}

void ANG_Player_Character::StartIgnoringServerLocationCorrection() {
}

void ANG_Player_Character::SetPlayerColor(ENG_PlayerColor PlayerColor) {
}

void ANG_Player_Character::Revive() {
}

void ANG_Player_Character::Restore() {
}

void ANG_Player_Character::OnGameplayEffectRemoved(const FActiveGameplayEffect& Effect) {
}

void ANG_Player_Character::OnDurationGameplayEffectGained(UAbilitySystemComponent* ASC, const FGameplayEffectSpec& EffectSpec, FActiveGameplayEffectHandle Handle) {
}

void ANG_Player_Character::HandleOnLanded(const FHitResult& Hit) {
}

void ANG_Player_Character::HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel) {
}

void ANG_Player_Character::HandleLevelPostLoad(FNG_LevelLoadingData CurrentLevel) {
}

void ANG_Player_Character::HandleGainedOrLostIsMoving(FGameplayTag Tag, int32 StackCount) {
}

void ANG_Player_Character::HandleGainedOrLostCannotBeHit(FGameplayTag Tag, int32 StackCount) {
}

void ANG_Player_Character::HandleGainedOrLostAbilityTypeActive(FGameplayTag Tag, int32 StackCount) {
}

int32 ANG_Player_Character::GetStatFromTag(FGameplayTag StatTag) {
    return 0;
}

ANG_PlayerState* ANG_Player_Character::GetNGPlayerState() const {
    return NULL;
}

ANG_PlayerController* ANG_Player_Character::GetNGPlayerController() const {
    return NULL;
}

TArray<ANG_TreeWeaponActor*> ANG_Player_Character::GetCurrentWeapons() const {
    return TArray<ANG_TreeWeaponActor*>();
}

ANG_Player_Character* ANG_Player_Character::GetCharacterFromPlayer(AActor* Player) {
    return NULL;
}

void ANG_Player_Character::Cosmetic_Client_HandleHitDamageDealt_Implementation(ANG_Character* Target, FNG_DamageEvent DamageEvent) {
}

void ANG_Player_Character::Client_HandleFullFatigue_Implementation(FVector_NetQuantize SourceLocation, float FatigueReceived) {
}


