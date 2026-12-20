#include "NG_EnvironmentalCharacter.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=CapsuleComponent -FallbackName=CapsuleComponent
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=SkeletalMeshComponent -FallbackName=SkeletalMeshComponent
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=SphereComponent -FallbackName=SphereComponent
#include "Net/UnrealNetwork.h"
#include "Engine/NetDriver.h"
#include "Components/CapsuleComponent.h"
#include "Components/PrimitiveComponent.h"
#include "PlayMontageCallbackProxy.h"
#include "Components/SphereComponent.h"

ANG_EnvironmentalCharacter::ANG_EnvironmentalCharacter(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->RootComponent = CreateDefaultSubobject<UCapsuleComponent>(TEXT("CapsuleComponent"));
    this->CapsuleComponent = (UCapsuleComponent*)RootComponent;
    this->AggroCollisionComponent = CreateDefaultSubobject<USphereComponent>(TEXT("AggroCollisionComponent"));
    this->SkeletalMeshComponent = CreateDefaultSubobject<USkeletalMeshComponent>(TEXT("SkeletalMeshComponent"));
    this->AggroRadius = 600.00f;
    this->IdleToInitTime = 5.00f;
    this->IsAggroed = false;
    this->AnimInstance = NULL;
    this->IsDying = false;
    this->DeathDuration = 6.00f;
    this->InitSequence = NULL;
    this->InitToIdleSequence = NULL;
    this->IdleSequence = NULL;
    this->IdleToInitSequence = NULL;
    this->CowerSequence = NULL;
    this->AggroCollisionComponent->SetupAttachment(RootComponent);
    this->SkeletalMeshComponent->SetupAttachment(RootComponent);
}

void ANG_EnvironmentalCharacter::OnRep_IsDying() {
}

void ANG_EnvironmentalCharacter::OnRep_IsAggroed() {
}

void ANG_EnvironmentalCharacter::OnHitboxCollisionOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}


void ANG_EnvironmentalCharacter::OnAggroCollisionEndOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
}

void ANG_EnvironmentalCharacter::OnAggroCollisionBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}


void ANG_EnvironmentalCharacter::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_EnvironmentalCharacter, IsAggroed);
    DOREPLIFETIME(ANG_EnvironmentalCharacter, IsDying);
}


