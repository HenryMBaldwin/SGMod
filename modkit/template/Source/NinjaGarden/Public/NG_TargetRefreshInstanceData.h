#pragma once
#include "CoreMinimal.h"
#include "NG_TargetRefreshInstanceData.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_TargetRefreshInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NonPlayable_Character* Actor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ReportCompleted;
    
    NINJAGARDEN_API FNG_TargetRefreshInstanceData();
};

