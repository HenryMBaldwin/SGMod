#pragma once
#include "CoreMinimal.h"
#include "InputTriggers.h"
#include "NG_InputTrigger_DelayedStartHoldAndRelease.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew, Config=Engine)
class NINJAGARDEN_API UNG_InputTrigger_DelayedStartHoldAndRelease : public UInputTriggerTimedBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DelayBeforeStart;
    
    UNG_InputTrigger_DelayedStartHoldAndRelease();

};

