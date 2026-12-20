#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "NG_LoadingProcessInterface.generated.h"

UINTERFACE(Blueprintable)
class NINJAGARDEN_API UNG_LoadingProcessInterface : public UInterface {
    GENERATED_BODY()
};

class NINJAGARDEN_API ING_LoadingProcessInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ShouldShowLoadingScreen(FString& OutReason) const;
    
};

