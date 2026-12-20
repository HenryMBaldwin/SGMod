#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "PhysicsEngine/PhysicalAnimationComponent.h"
#include "NG_DamageEvent.h"
#include "NG_HitreactComponent.generated.h"

class AActor;
class AController;
class APawn;
class USkeletalMeshComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_HitreactComponent : public UPhysicalAnimationComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FName> JiggleRootBones;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FName> IgnoreBones;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsEnabled;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* SkeletalMesh;
    
    UNG_HitreactComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void Player_HandleDamageReceived(FNG_DamageEvent DamageReceived, AActor* SourceActor);
    
    UFUNCTION(BlueprintCallable)
    void NPC_HandleDamageReceived(FNG_DamageEvent Damage);
    
    UFUNCTION(BlueprintCallable)
    void HitReact(FVector Impulse, float InDuration, float InBlendWeight);
    
    UFUNCTION(BlueprintCallable)
    void HandlePlayerControllerChanged(APawn* Pawn, AController* OldController, AController* NewController);
    
};

