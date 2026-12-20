#pragma once
#include "CoreMinimal.h"
#include "NG_AggroStruct.generated.h"

class ANG_NonPlayable_Character;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AggroStruct {
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TSet<TWeakObjectPtr<ANG_NonPlayable_Character>> Set;
    
    NINJAGARDEN_API FNG_AggroStruct();
};

