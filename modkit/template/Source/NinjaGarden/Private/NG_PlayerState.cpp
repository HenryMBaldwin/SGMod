#include "NG_PlayerState.h"
#include "NG_AbilitySystemComponent.h"
#include "NG_PlayerAttributeSet.h"
#include "NG_SharedAttributeSet.h"
#include "Net/UnrealNetwork.h"
#include "Engine/NetDriver.h"
#include "NG_PlayerController.h"
#include "NG_Player_Character.h"
#include "NG_ClassAsset.h"
#include "NG_HUDLayout.h"
#include "NG_ItemAsset.h"
#include "NG_TargetComponent.h"
#include "NG_TreeItemAsset.h"

ANG_PlayerState::ANG_PlayerState(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->PlayerColor = ENG_PlayerColor::White;
    this->AbilitySet = NULL;
    this->AbilitySystemComponent = CreateDefaultSubobject<UNG_AbilitySystemComponent>(TEXT("AbilitySystemComponent"));
    this->LevelUps = 0;
    this->DefaultClass = NULL;
    this->DefaultWeapon = NULL;
    this->DefaultMushroom = NULL;
    this->ProgressionInitialized = false;
    this->PlayerAttributeSet = CreateDefaultSubobject<UNG_PlayerAttributeSet>(TEXT("PlayerAttributeSet"));
    this->SharedAttributeSet = CreateDefaultSubobject<UNG_SharedAttributeSet>(TEXT("SharedAttributeSet"));
    this->Target = NULL;
}

void ANG_PlayerState::UnEquipItems_Implementation(const TArray<UNG_ItemAsset*>& Items, int32 StacksToRemove) {
}

void ANG_PlayerState::UnEquipItemByTag_Implementation(FGameplayTag ItemTag, int32 StacksToRemove, bool ExactMatch) {
}

void ANG_PlayerState::UnEquipItem_Implementation(UNG_ItemAsset* ItemAsset, int32 StacksToRemove) {
}

void ANG_PlayerState::UnEquipAllItems_Implementation() {
}

void ANG_PlayerState::SetLevelUps(int32 NewLevelUps) {
}

void ANG_PlayerState::ServerSendGameplayEventToActor_Implementation(AActor* Actor, FGameplayTag EventTag, FGameplayEventData Payload) {
}

void ANG_PlayerState::ServerResetProgression_Implementation() {
}

void ANG_PlayerState::ServerReceiveWeaponHitData_Implementation(FGameplayAbilityTargetData_WeaponHit WeaponHitData) {
}

void ANG_PlayerState::ServerReceiveAbilityHitData_Implementation(FNG_AbilityHit AbilityHit) {
}

void ANG_PlayerState::ServerInitProgression_Implementation(const TArray<FGameplayTag>& ProgressionTags, const TArray<int32>& ProgressionCounts) {
}

void ANG_PlayerState::ServerGiveReward(const TArray<FNG_RewardDefinition>& Rewards, bool IgnoreConditions) {
}

void ANG_PlayerState::ServerAddProgressionTags(TArray<FNG_AddProgressionInfo> NewProgressionTags) {
}

void ANG_PlayerState::ServerAddProgressionTag(FGameplayTag NewProgressionTag, int32 Count, int32 Limit, bool WriteSave) {
}

void ANG_PlayerState::Server_SetPlayerColor_Implementation(ENG_PlayerColor InPlayerColor) {
}

void ANG_PlayerState::RemoveAllWeaponSwingCues(AActor* TargetActor) {
}

bool ANG_PlayerState::PawnIsLocallyControlled() {
    return false;
}

void ANG_PlayerState::OnRep_PlayerColor() {
}

void ANG_PlayerState::OnRep_MyTeamID(FNG_TeamId OldTeamID) {
}

void ANG_PlayerState::OnRep_LevelUps(int32 PreviousLevelUps) {
}


void ANG_PlayerState::InternalServerAddProgressionTags_Implementation(const TArray<FNG_AddProgressionInfo>& NewProgressionTags) {
}

void ANG_PlayerState::InternalClientAddProgressionTags_Implementation(const TArray<FNG_AddProgressionInfo>& NewProgressionTags) {
}

void ANG_PlayerState::GiveBlood_Implementation(int32 Blood) {
}

void ANG_PlayerState::GetWeaponSwingGameplayCues(TArray<FGameplayTag>& OutGameplayCues) {
}

UNG_TargetComponent* ANG_PlayerState::GetTarget() const {
    return NULL;
}

TArray<FGameplayTag> ANG_PlayerState::GetPendingUnlocks() {
    return TArray<FGameplayTag>();
}

ANG_PlayerController* ANG_PlayerState::GetNGPlayerController() const {
    return NULL;
}

ANG_Player_Character* ANG_PlayerState::GetNGPlayerCharacter() const {
    return NULL;
}

UNG_HUDLayout* ANG_PlayerState::GetNGHUD() const {
    return NULL;
}

UNG_TreeItemAsset* ANG_PlayerState::GetEquippedWeapon() {
    return NULL;
}

UNG_ItemAsset* ANG_PlayerState::GetEquippedUtility() {
    return NULL;
}

TArray<UNG_ItemAsset*> ANG_PlayerState::GetEquippedItems(FGameplayTagContainer RequireTags, FGameplayTagContainer IgnoreTags) {
    return TArray<UNG_ItemAsset*>();
}

int32 ANG_PlayerState::GetEquippedItemLevelFromTag(FGameplayTag ItemTag, bool& HaveItem) {
    return 0;
}

int32 ANG_PlayerState::GetEquippedItemLevel(UNG_ItemAsset* Item, bool& HaveItem) {
    return 0;
}

UNG_ClassAsset* ANG_PlayerState::GetEquippedClass() {
    return NULL;
}

void ANG_PlayerState::EquipItem_Implementation(UNG_ItemAsset* ItemAsset, int32 Level, bool OverrideLevel) {
}

void ANG_PlayerState::EquipDefaultCalling_Implementation(UNG_ItemAsset* ItemAsset, int32 Level) {
}

void ANG_PlayerState::ClientSendAbilityHit(const FNG_AbilityHit& AbilityHit) {
}

void ANG_PlayerState::ClientResetProgression_Implementation() {
}

void ANG_PlayerState::ClientReceiveReward_Implementation(FNG_Rewards Rewards) {
}

void ANG_PlayerState::Client_RegisterAwarenessAchieved_Implementation(int32 Level, ENG_Domain Domain) {
}

void ANG_PlayerState::ClearPendingUnlocks() {
}

void ANG_PlayerState::AddLevelUps(int32 NewLevelUps) {
}

void ANG_PlayerState::AddBloodFromEnemyDeath(int32 Blood) {
}

void ANG_PlayerState::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_PlayerState, PlayerColor);
    DOREPLIFETIME(ANG_PlayerState, AbilitySet);
    DOREPLIFETIME(ANG_PlayerState, RunStats);
    DOREPLIFETIME(ANG_PlayerState, LevelUps);
    DOREPLIFETIME(ANG_PlayerState, DefaultClass);
    DOREPLIFETIME(ANG_PlayerState, DefaultWeapon);
    DOREPLIFETIME(ANG_PlayerState, DefaultMushroom);
    DOREPLIFETIME(ANG_PlayerState, FastArray_EquippedItems);
    DOREPLIFETIME(ANG_PlayerState, MyTeamID);
    DOREPLIFETIME(ANG_PlayerState, Target);
}


