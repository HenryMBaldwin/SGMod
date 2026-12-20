#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "ENG_PlayerColor.h"
#include "NG_PlayerColorSetup.generated.h"

class UMaterialInterface;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_PlayerColorSetup {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_PlayerColor Color;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Name;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMaterialInterface* Material;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FLinearColor LinearColor;
    
    NINJAGARDEN_API FNG_PlayerColorSetup();
};

