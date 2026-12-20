#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_PortalInfo.h"
#include "NG_PortalSpawner.generated.h"

class ANG_Portal;
class UNG_PortalCondition;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_PortalSpawner : public AActor {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UNG_PortalCondition*> AppearanceConditions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ANG_Portal*> SpawnedPortals;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_PortalInfo> Portals;
    
public:
    ANG_PortalSpawner(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void ForceShowPortals();
    
    UFUNCTION(BlueprintCallable)
    void ForceHidePortals();
    
};

