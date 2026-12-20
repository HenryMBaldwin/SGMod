#pragma once
#include "CoreMinimal.h"
#include "Net/Serialization/FastArraySerializer.h"
#include "NG_InventoryItem.h"
#include "NG_FastArray_InventoryItems.generated.h"

class ANG_PlayerState;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_FastArray_InventoryItems : public FFastArraySerializer {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_InventoryItem> Items;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, NotReplicated, meta=(AllowPrivateAccess=true))
    ANG_PlayerState* Owner;
    
    FNG_FastArray_InventoryItems();
};

