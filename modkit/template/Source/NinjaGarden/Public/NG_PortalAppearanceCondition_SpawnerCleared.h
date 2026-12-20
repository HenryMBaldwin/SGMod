#pragma once
#include "CoreMinimal.h"
#include "NG_PortalCondition.h"
#include "NG_PortalAppearanceCondition_SpawnerCleared.generated.h"

class AActor;
class UNG_EnemySpawnerComponent;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_PortalAppearanceCondition_SpawnerCleared : public UNG_PortalCondition {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* SpawnerToClear;
    
public:
    UNG_PortalAppearanceCondition_SpawnerCleared();

protected:
    UFUNCTION(BlueprintCallable)
    void OnSpawnerCleared(UNG_EnemySpawnerComponent* Spawner);
    
};

