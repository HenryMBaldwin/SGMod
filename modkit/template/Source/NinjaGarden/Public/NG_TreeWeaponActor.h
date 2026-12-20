#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_TreeWeaponActor.generated.h"

class USceneComponent;
class USkeletalMeshComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_TreeWeaponActor : public AActor {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* SceneRootComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* Mesh;
    
public:
    ANG_TreeWeaponActor(const FObjectInitializer& ObjectInitializer);

};

