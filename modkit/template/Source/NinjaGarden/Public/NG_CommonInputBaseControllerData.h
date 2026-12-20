#pragma once
#include "CoreMinimal.h"
#include "CommonInputBaseTypes.h"
#include "CommonInputBaseTypes.h"
#include "InputCoreTypes.h"
#include "NG_CommonInputBaseControllerData.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_CommonInputBaseControllerData : public UCommonInputBaseControllerData {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FCommonInputKeyBrushConfiguration DefaultBrushToUse;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FKey> KeysToSkipDisplayingKeyName;
    
public:
    UNG_CommonInputBaseControllerData();

};

