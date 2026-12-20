#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "StateTreeTaskBase.h"
#include "NG_StateTreeTask_WaitTilNotIncapacitated.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTreeTask_WaitTilNotIncapacitated : public FStateTreeTaskCommonBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer IncapacitatedTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool StopMovementOnEnter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool Invert;
    
    FNG_StateTreeTask_WaitTilNotIncapacitated();
};

