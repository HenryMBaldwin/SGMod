#pragma once
#include "CoreMinimal.h"
#include "NG_HasIncapacitatedTagsData.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_HasIncapacitatedTagsData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_NonPlayable_Character* Actor;
    
    FNG_HasIncapacitatedTagsData();
};

