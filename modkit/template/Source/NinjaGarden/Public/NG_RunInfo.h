#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "ENG_Domain.h"
#include "ENG_RunState.h"
#include "ENG_VictoryState.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_RunInfo.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_RunInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_RunState RunState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_VictoryState VictoryState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_Domain Domain;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer Tags;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double StartedAt;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double EndedAt;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double SavedAt;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGateHandle Gate;
    
    NINJAGARDEN_API FNG_RunInfo();
};

