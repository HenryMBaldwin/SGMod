#include "NG_NonPlayable_Character.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=AnimationBudgetAllocator -ObjectName=SkeletalMeshComponentBudgeted -FallbackName=SkeletalMeshComponentBudgeted
#include "NG_AbilitySystemComponent.h"
#include "NG_HealthBarComponent.h"
#include "NG_RagdollingComponent.h"
#include "NG_SharedAttributeComponent.h"
#include "NG_StateTreeComponent.h"
#include "Net/UnrealNetwork.h"
#include "Templates/SubclassOf.h"
#include "Engine/NetDriver.h"
#include "Animation/AnimInstance.h"
#include "PlayMontageCallbackProxy.h"
#include "SkeletalMeshComponentBudgeted.h"

ANG_NonPlayable_Character::ANG_NonPlayable_Character(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer.SetDefaultSubobjectClass<USkeletalMeshComponentBudgeted>(TEXT("CharacterMesh0"))) {
    this->bAutoInit = true;
    this->bForceAnimationBlueprint = false;
    this->bHasAggroed = false;
    this->BaseClassAbilitySet = NULL;
    this->DistinctAbilitySet = NULL;
    this->AttributeComponent = CreateDefaultSubobject<UNG_SharedAttributeComponent>(TEXT("SharedAttributeComponent"));
    this->bClientShouldInitialize = false;
    this->Target = NULL;
    this->PatrolSpline = NULL;
    this->PatrolForward = true;
    this->PatrolBackAndForth = true;
    this->bIsInitialized = false;
    this->AbilitySystemComponent = CreateDefaultSubobject<UNG_AbilitySystemComponent>(TEXT("AbilitySystemComponent"));
    this->StateTreeComponent = CreateDefaultSubobject<UNG_StateTreeComponent>(TEXT("StateTreeComponent"));
    this->HealthBarWidgetComponent = CreateDefaultSubobject<UNG_HealthBarComponent>(TEXT("HealthBarWidgetComponent"));
    this->StunEndLength = 0.00f;
    this->bInCombat = false;
    this->BloodValue = 0.00f;
    this->ForcedItemDrop = NULL;
    this->Lifetime = -1.00f;
    this->DeathDuration = 300.00f;
    this->IdleAnimation = NULL;
    this->SpawnerComponent = NULL;
    this->AggroRange = 2000.00f;
    this->DeAggroRange = 3000.00f;
    this->TargetRefreshedQueued = false;
    this->Phase = 0;
    this->MaterialOverride = NULL;
    this->PublicInstigator = NULL;
    this->MoveToTarget = NULL;
    this->AvoidanceGroup = 1;
    this->SpawnStateTree = NULL;
    this->AnimLayer = NULL;
    this->IgnoreActorRotationDuringHitReact = false;
    this->RagdollingComponent = CreateDefaultSubobject<UNG_RagdollingComponent>(TEXT("RagdollingComponent"));
    this->OutOfCombatMovementTickInterval = 0.03f;
    this->OutOfCombatAnimationTickInterval = 0.00f;
    this->ShouldCrowdSimulate = true;
    this->DeathMontageWeight = 1.00f;
    this->DeathRagdollImpulseWeight = 1.00f;
    this->IsMirrorSummon = false;
    this->UseSummonCollisionAndAvoidanceProfile = false;
    this->HealthBarWidgetComponent->SetupAttachment(RootComponent);
    const FProperty* p_Mesh = GetClass()->FindPropertyByName("Mesh");
    (*p_Mesh->ContainerPtrToValuePtr<USkeletalMeshComponent*>(this))->SetupAttachment(RootComponent);
}

void ANG_NonPlayable_Character::ToggleCrowdSimulation(bool Enable) {
}

void ANG_NonPlayable_Character::SuspendMesh(bool UseDeathPose) {
}

void ANG_NonPlayable_Character::SetTarget_Implementation(AActor* NewTarget) {
}

void ANG_NonPlayable_Character::SetFixedBrakingDistance(float DistanceToEndOfPath) {
}

void ANG_NonPlayable_Character::ServerSetInCombat_Implementation(bool InCombat) {
}


void ANG_NonPlayable_Character::ServerInitEnemy_Implementation() {
}

void ANG_NonPlayable_Character::RemoveAfterDeath() {
}

void ANG_NonPlayable_Character::OnRep_UseSummonCollisionAndAvoidanceProfile() {
}

void ANG_NonPlayable_Character::OnRep_Target() {
}

void ANG_NonPlayable_Character::OnRep_MaterialOverride() {
}

void ANG_NonPlayable_Character::OnRep_InCombat() {
}

void ANG_NonPlayable_Character::OnRep_ClientShouldInitialize() {
}

void ANG_NonPlayable_Character::OnDeathMontageBlendOut() {
}

void ANG_NonPlayable_Character::LinkCharacterAnimLayer(TSubclassOf<UAnimInstance> AnimClass) {
}




void ANG_NonPlayable_Character::HandleUntargetableTagChanged(const FGameplayTag GameplayTag, int32 Count) {
}

void ANG_NonPlayable_Character::HandleSpawnTreeRunStatusChange(EStateTreeRunStatus StateTreeRunStatus) {
}

void ANG_NonPlayable_Character::HandleDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState) {
}

void ANG_NonPlayable_Character::FinishSuspendMesh() {
}

void ANG_NonPlayable_Character::ClientInitEnemy() {
}

void ANG_NonPlayable_Character::ClearFixedBrakingDistance() {
}

void ANG_NonPlayable_Character::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_NonPlayable_Character, bClientShouldInitialize);
    DOREPLIFETIME(ANG_NonPlayable_Character, Target);
    DOREPLIFETIME(ANG_NonPlayable_Character, InitLocation);
    DOREPLIFETIME(ANG_NonPlayable_Character, bInCombat);
    DOREPLIFETIME(ANG_NonPlayable_Character, BloodValue);
    DOREPLIFETIME(ANG_NonPlayable_Character, IdleAnimation);
    DOREPLIFETIME(ANG_NonPlayable_Character, SpawnerComponent);
    DOREPLIFETIME(ANG_NonPlayable_Character, Phase);
    DOREPLIFETIME(ANG_NonPlayable_Character, MaterialOverride);
    DOREPLIFETIME(ANG_NonPlayable_Character, IsMirrorSummon);
    DOREPLIFETIME(ANG_NonPlayable_Character, UseSummonCollisionAndAvoidanceProfile);
}


