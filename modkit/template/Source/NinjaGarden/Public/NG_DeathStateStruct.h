#pragma once
#include "CoreMinimal.h"
#include "Engine/NetSerialization.h"
#include "ENG_DeathState.h"
#include "ENG_MeshDeathState.h"
#include "NG_DeathStateStruct.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_DeathStateStruct {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_DeathState DeathState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector_NetQuantize DeathImpulse;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_MeshDeathState MeshDeathState;
    
    NINJAGARDEN_API FNG_DeathStateStruct();
};

