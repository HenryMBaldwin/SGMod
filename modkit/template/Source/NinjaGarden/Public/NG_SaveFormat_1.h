#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_SaveFormat_Base.h"
#include "NG_SaveFormat_1.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_SaveFormat_1 : public UNG_SaveFormat_Base {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, int32> TagMap;
    
    UNG_SaveFormat_1();

};

