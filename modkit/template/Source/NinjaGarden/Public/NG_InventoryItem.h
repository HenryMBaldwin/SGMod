#pragma once
#include "CoreMinimal.h"
#include "Net/Serialization/FastArraySerializer.h"
#include "NG_EquippedItemHandles.h"
#include "NG_InventoryItem.generated.h"

class UNG_ItemAsset;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_InventoryItem : public FFastArraySerializerItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* ItemAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Level;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, NotReplicated, meta=(AllowPrivateAccess=true))
    FNG_EquippedItemHandles EquippedHandles;
    
    FNG_InventoryItem();
};

