#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintAsyncActionBase.h"
#include "NG_DialogResultMCDelegateDelegate.h"
#include "NG_AsyncAction_ShowConfirmation.generated.h"

class ULocalPlayer;
class UNG_AsyncAction_ShowConfirmation;
class UNG_DialogDescriptor;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_ShowConfirmation : public UBlueprintAsyncActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_DialogResultMCDelegate OnResult;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UObject* WorldContextObject;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    ULocalPlayer* TargetLocalPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UNG_DialogDescriptor* Descriptor;
    
public:
    UNG_AsyncAction_ShowConfirmation();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic, meta=(WorldContext="InWorldContextObject"))
    static UNG_AsyncAction_ShowConfirmation* ShowConfirmationConfirmCancel(UObject* InWorldContextObject, FText Title, FText Message);
    
};

