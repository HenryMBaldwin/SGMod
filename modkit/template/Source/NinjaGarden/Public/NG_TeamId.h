#pragma once
#include "CoreMinimal.h"
#include "ENG_TeamId.h"
#include "NG_TeamId.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_TeamId {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_TeamId TeamID;
    
public:
    FNG_TeamId();
};

