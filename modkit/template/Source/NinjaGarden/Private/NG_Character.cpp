#include "NG_Character.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=MotionWarping -ObjectName=MotionWarpingComponent -FallbackName=MotionWarpingComponent
//CROSS-MODULE INCLUDE V2: -ModuleName=NavigationSystem -ObjectName=NavigationInvokerComponent -FallbackName=NavigationInvokerComponent
#include "NG_CharacterMovementComponent.h"
#include "NG_ConversationParticipantComponent.h"
#include "NG_HitreactComponent.h"
#include "Net/UnrealNetwork.h"
#include "Engine/NetDriver.h"
#include "MotionWarpingComponent.h"
#include "NG_GameplayAbility.h"
#include "NG_SharedAttributeComponent.h"
#include "NavigationInvokerComponent.h"
#include "UObject/Object.h"
#include "Components/PrimitiveComponent.h"

ANG_Character::ANG_Character(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer.SetDefaultSubobjectClass<UNG_CharacterMovementComponent>(TEXT("CharMoveComp"))) {
    this->ShouldTriggerOnDeathEvents = true;
    this->MotionWarpingComponent = CreateDefaultSubobject<UMotionWarpingComponent>(TEXT("MotionWarpingComponent"));
    this->StunMontage = NULL;
    this->HitReactMontage = NULL;
    this->BlockingHitReactMontage = NULL;
    this->DeathMontage = NULL;
    this->DeathPose = NULL;
    this->DeathSound = NULL;
    this->HitreactComponent = CreateDefaultSubobject<UNG_HitreactComponent>(TEXT("HitreactComponent"));
    this->ConversationComponent = CreateDefaultSubobject<UNG_ConversationParticipantComponent>(TEXT("ConversationComponent"));
    this->NavInvokerComponent = CreateDefaultSubobject<UNavigationInvokerComponent>(TEXT("NavInvokerComponent"));
    this->MovementSpeedTargetInterpSpeed = 6.00f;
    this->TimeDilationTargetInterpSpeed = 1.00f;
    this->SizeScaleTargetInterpSpeed = 1.00f;
    this->DefaultJumpVelocity = 775.00f;
    this->DefaultGravityScale = 2.00f;
}

bool ANG_Character::SafeTeleportTo(FVector Location, FRotator Rotation) {
    return false;
}




void ANG_Character::OnRep_MyTeamID(FNG_TeamId OldTeamID) {
}

void ANG_Character::OnHitboxBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}


void ANG_Character::OnConversationUpdated(const FClientConversationMessagePayload& Message) {
}

void ANG_Character::OnConversationStatusChanged(bool Started) {
}

void ANG_Character::OnControllerChangedTeam(UObject* TeamAgent, int32 OldTeam, int32 NewTeam) {
}

void ANG_Character::Multicast_SetWarpTarget_Implementation(FName Target, FVector TargetLocation) {
}

void ANG_Character::KillCharacter(bool CountAsDeath) {
}


bool ANG_Character::IsSummon() {
    return false;
}

bool ANG_Character::IsDeadOrDying() const {
    return false;
}

bool ANG_Character::IsAlive() const {
    return false;
}

void ANG_Character::InternalOnTimeDilationChange(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor) {
}

void ANG_Character::InternalOnSizeScaleChange(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor) {
}

void ANG_Character::InternalOnRotationRateChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor) {
}

void ANG_Character::InternalOnMovementSpeedChange(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor) {
}

void ANG_Character::InternalOnHealthChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor) {
}

void ANG_Character::InternalOnEnergyChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* InstigatorActor) {
}

int32 ANG_Character::GetSwiftness(bool UseInstigatorIfAvailable) {
    return 0;
}

int32 ANG_Character::GetStrength(bool UseInstigatorIfAvailable) {
    return 0;
}

int32 ANG_Character::GetStamina(bool UseInstigatorIfAvailable) {
    return 0;
}

int32 ANG_Character::GetResilience(bool UseInstigatorIfAvailable) {
    return 0;
}

FNG_PlayerStats ANG_Character::GetPlayerAttributes() {
    return FNG_PlayerStats{};
}

UNG_CharacterMovementComponent* ANG_Character::GetNGMovementComponent() const {
    return NULL;
}

int32 ANG_Character::GetLuck(bool UseInstigatorIfAvailable) {
    return 0;
}

int32 ANG_Character::GetIntelligence(bool UseInstigatorIfAvailable) {
    return 0;
}

int32 ANG_Character::GetFinesse(bool UseInstigatorIfAvailable) {
    return 0;
}

int32 ANG_Character::GetFaith(bool UseInstigatorIfAvailable) {
    return 0;
}

ENG_DeathState ANG_Character::GetDeathState() const {
    return ENG_DeathState::Alive;
}

float ANG_Character::GetCurrentMovementSpeedScalar() const {
    return 0.0f;
}

UNG_ConversationParticipantComponent* ANG_Character::GetConversationComponent() {
    return NULL;
}

void ANG_Character::GetActiveAbilitiesWithTags(FGameplayTagContainer AbilityTags, TArray<UNG_GameplayAbility*>& ActiveAbilities) {
}

void ANG_Character::CallClientJump_Implementation() {
}

bool ANG_Character::ActivateAbilitiesWithTags(FGameplayTagContainer AbilityTags, bool bAllowRemoteActivation) {
    return false;
}

void ANG_Character::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_Character, ShouldTriggerOnDeathEvents);
    DOREPLIFETIME(ANG_Character, MyTeamID);
}


