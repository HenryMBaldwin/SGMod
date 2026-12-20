#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "NG_AbilitySet_AttributeSet.generated.h"

class UAttributeSet;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AbilitySet_AttributeSet {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UAttributeSet> AttributeSet;
    
    NINJAGARDEN_API FNG_AbilitySet_AttributeSet();
};

