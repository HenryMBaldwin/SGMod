#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "AttributeSet.h"
#include "GameplayTagContainer.h"
#include "NG_MessageSubsystem.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_MessageSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UNG_MessageSubsystem();

    UFUNCTION(BlueprintCallable)
    void BroadcastMessage(FGameplayTag Channel, FGameplayAttribute Attribute);
    
};

