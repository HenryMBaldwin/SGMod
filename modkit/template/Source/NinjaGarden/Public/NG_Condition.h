#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "NG_Condition.generated.h"

class AActor;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_Condition : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsEnabled;
    
    UNG_Condition();

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Tick(float DeltaTime);
    
    UFUNCTION(BlueprintCallable)
    void SetFulfilled(bool bFulfilled);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    bool RequiresTick() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsFulfilled() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Initialize(AActor* OptionalActor, UObject* OptionalObject);
    
};

