#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_PlayerBloodPouch.h"
#include "NG_SaveFormat_Base.h"
#include "NG_SaveFormat_2.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_SaveFormat_2 : public UNG_SaveFormat_Base {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, int32> TagMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_PlayerBloodPouch DroppedBloodPouch;
    
    UNG_SaveFormat_2();

};

