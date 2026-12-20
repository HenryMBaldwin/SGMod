#pragma once
#include "CoreMinimal.h"
#include "Blueprint/StateTreeTaskBlueprintBase.h"
#include "NG_StateTreeTask_SummonHasValidPaths.generated.h"

class ANG_NonPlayable_Character;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_StateTreeTask_SummonHasValidPaths : public UStateTreeTaskBlueprintBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<ANG_NonPlayable_Character> WeakNPC;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TimeBetweenChecks;
    
    UNG_StateTreeTask_SummonHasValidPaths(const FObjectInitializer& ObjectInitializer);

};

