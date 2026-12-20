#pragma once
#include "CoreMinimal.h"
#include "NG_ShopItem.generated.h"

class UNG_ItemAsset;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ShopItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* Item;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Level;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Cost;
    
    FNG_ShopItem();
};

