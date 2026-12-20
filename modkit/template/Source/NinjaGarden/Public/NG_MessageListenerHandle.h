#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_MessageListenerHandle.generated.h"

class UNG_MessageSubsystem;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_MessageListenerHandle {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<UNG_MessageSubsystem> Subsystem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    FGameplayTag Channel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    FNG_MessageListenerHandle();
};

