#include "NG_PlayerController.h"
#include "NG_CheatManager.h"
#include "NG_PlayerCameraManager.h"
#include "Engine/NetDriver.h"
#include "NG_Character.h"
#include "NG_GameState.h"
#include "NG_PlayerState.h"
#include "NG_Player_Character.h"
#include "NG_GameplayAbility.h"
#include "NG_HUDLayout.h"
#include "NG_TargetComponent.h"
#include "UObject/Object.h"

ANG_PlayerController::ANG_PlayerController(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->PlayerCameraManagerClass = ANG_PlayerCameraManager::StaticClass();
    this->CheatClass = UNG_CheatManager::StaticClass();
    this->ClickEventKeys.AddDefaulted(1);
    this->ShowAdvancedNumbers = false;
    this->DrawLockOnDebug = false;
    this->LockOnTargetSnapSpeed = 5.00f;
    this->LockOnTargetMaxDistance = 5000.00f;
    this->LockOnTargetNearHeightOffset = -70.00f;
    this->LockOnTargetFarHeightOffset = -200.00f;
    this->LockOnTargetHeightLerpDistance = 0.00f;
    this->DistanceToSearch = 0.00f;
    this->DistanceFromCameraToStartSearch = 0.00f;
    this->WidthToSearch = 0.00f;
    this->HeightToSearch = 0.00f;
    this->InputConfig = NULL;
    this->TargetLockedInputMapping = NULL;
    this->TurnRateGamepad = 50.00f;
    this->AutoControlRotateSpeed = 1.00f;
    this->AutoControlRotateSpeedBoundingBoxLimit = 5;
    this->AutoControlRotateSpeedBoundingBoxSize = 10;
    this->AutoControlRotateSpeedBoundingSize = 100.00f;
    this->AutoControlRotateSpeedActiveScalar = 0.50f;
    this->AutoRotateInterpSpeed = 8.00f;
    this->ForceFeedbackLight = NULL;
    this->ForceFeedbackMedium = NULL;
    this->ForceFeedbackHeavy = NULL;
    this->bShouldCameraTrackTarget = true;
    this->PlayerCharacter = NULL;
    this->LastSeenPlayerState = NULL;
}

void ANG_PlayerController::StopAllForceFeedback() {
}

void ANG_PlayerController::SetLockOnTarget(UNG_TargetComponent* NewTarget) {
}

void ANG_PlayerController::SetDefaultWeapon(FPrimaryAssetId Weapon) {
}

void ANG_PlayerController::SetDefaultMushroom(FPrimaryAssetId Mushroom) {
}

void ANG_PlayerController::SetDefaultClass(FPrimaryAssetId Class) {
}

void ANG_PlayerController::ServerSetLockOnTarget_Implementation(UNG_TargetComponent* NewTarget) {
}

void ANG_PlayerController::ServerPlayerReady_Implementation() {
}

void ANG_PlayerController::ServerAttemptUnstuck_Implementation() {
}

void ANG_PlayerController::ResumeTrackingCameraMovement() {
}

void ANG_PlayerController::PlayForceFeedback(EForceFeedbackStrength Strength) {
}

void ANG_PlayerController::PauseTrackingCameraMovement() {
}

void ANG_PlayerController::OnPlayerStateChangedTeam(UObject* TeamAgent, int32 OldTeam, int32 NewTeam) {
}

void ANG_PlayerController::OnLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel) {
}



void ANG_PlayerController::HandleOnTargetableUpdate(AActor* OwningActor, bool IsTargetable) {
}

UNG_TargetComponent* ANG_PlayerController::GetTarget() const {
    return NULL;
}

ANG_PlayerState* ANG_PlayerController::GetNGPlayerState() const {
    return NULL;
}

ANG_Player_Character* ANG_PlayerController::GetNGPlayerCharacter() const {
    return NULL;
}

ANG_PlayerCameraManager* ANG_PlayerController::GetNGPlayerCameraManager() const {
    return NULL;
}

UNG_HUDLayout* ANG_PlayerController::GetNGHUD() const {
    return NULL;
}

FVector2D ANG_PlayerController::GetMovementInputVector2D() const {
    return FVector2D{};
}

ANG_GameState* ANG_PlayerController::GetGameState() const {
    return NULL;
}

void ANG_PlayerController::GetDirectionalTargetableEnemies(TArray<UNG_TargetComponent*>& Targetables, ETargetableDirection Direction) const {
}

UNG_TargetComponent* ANG_PlayerController::GetBestTargetableEnemy() const {
    return NULL;
}

UNG_TargetComponent* ANG_PlayerController::GetBestDirectionalTargetable(const FVector2D& Direction) const {
    return NULL;
}

void ANG_PlayerController::Disconnect() {
}

void ANG_PlayerController::ClientPlayerReady() {
}

void ANG_PlayerController::Client_Cosmetic_RegisterDamageReceived_Implementation(FNG_DamageEvent DamageReceived, AActor* SourceActor) {
}

void ANG_PlayerController::Client_Cosmetic_RegisterDamageDealt_Implementation(FNG_DamageEvent DamageDealt, ANG_Character* TargetCharacter) {
}

void ANG_PlayerController::Client_Cosmetic_HealingReceived_Implementation() {
}

void ANG_PlayerController::BroadcastFailedAbilityNumeric(FGameplayTag AbilityTag, const UNG_GameplayAbility* Ability) {
}

void ANG_PlayerController::AttemptUnstuck() {
}


