#pragma once
#include "CoreMinimal.h"
#include "UObject/PrimaryAssetId.h"
#include "NG_RunSave_PlayerItem.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_RunSave_PlayerItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FPrimaryAssetId ItemAssetId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Level;
    
    NINJAGARDEN_API FNG_RunSave_PlayerItem();
};

