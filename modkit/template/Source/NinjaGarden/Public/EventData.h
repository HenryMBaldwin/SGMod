#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "NG_EventDataTagRequirements.h"
#include "EventData.generated.h"

class AActor;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FEventData : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<AActor> SoftClassRef;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName LevelNameRef;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_EventDataTagRequirements TagRequirements;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Weight;
    
    NINJAGARDEN_API FEventData();
};

