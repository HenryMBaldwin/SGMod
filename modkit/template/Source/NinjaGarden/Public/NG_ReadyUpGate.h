#pragma once
#include "CoreMinimal.h"
#include "GameFramework/OnlineReplStructs.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_ReadyUpGate.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ReadyUpGate {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGateHandle Handle;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double MaxWaitDuration;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double MaxWaitDurationAfterFirstReady;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsActive;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double EndsAt;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FUniqueNetIdRepl> ReadyPlayers;
    
    NINJAGARDEN_API FNG_ReadyUpGate();
};

