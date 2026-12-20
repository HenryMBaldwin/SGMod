#pragma once
#include "CoreMinimal.h"
#include "UObject/PrimaryAssetId.h"
#include "NG_AvailableBlessings.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AvailableBlessings {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FPrimaryAssetId> Blessings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FPrimaryAssetId> StrongerCursesBlessings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool Enabled;
    
    NINJAGARDEN_API FNG_AvailableBlessings();
};

