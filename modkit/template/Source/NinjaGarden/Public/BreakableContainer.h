#pragma once
#include "CoreMinimal.h"
#include "Net/Serialization/FastArraySerializer.h"
#include "Breakable.h"
#include "BreakableContainer.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FBreakableContainer : public FFastArraySerializer {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FBreakable> Items;
    
    NINJAGARDEN_API FBreakableContainer();
};

