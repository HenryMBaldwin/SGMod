#pragma once
#include "CoreMinimal.h"
#include "NG_WaitTilNotIncapacitatedData.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_WaitTilNotIncapacitatedData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NonPlayable_Character* Actor;
    
    NINJAGARDEN_API FNG_WaitTilNotIncapacitatedData();
};

