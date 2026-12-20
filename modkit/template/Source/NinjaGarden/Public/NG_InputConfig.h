#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "NG_InputAction.h"
#include "NG_InputConfig.generated.h"

UCLASS(Blueprintable, Const)
class NINJAGARDEN_API UNG_InputConfig : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_InputAction> NativeInputActions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_InputAction> AbilityInputActions;
    
    UNG_InputConfig();

};

