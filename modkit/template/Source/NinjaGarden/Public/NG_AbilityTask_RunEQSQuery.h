#pragma once
#include "CoreMinimal.h"
#include "EnvironmentQuery/EnvQueryTypes.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "NG_AbilityTask_RunEQSQuery_ResultDelegate.h"
#include "NG_AbilityTask_RunEQSQuery.generated.h"

class UEnvQuery;
class UGameplayAbility;
class UNG_AbilityTask_RunEQSQuery;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityTask_RunEQSQuery : public UAbilityTask {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_AbilityTask_RunEQSQuery_Result OnQueryCompleted;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UEnvQuery* QueryTemplate;
    
public:
    UNG_AbilityTask_RunEQSQuery();

private:
    UFUNCTION(BlueprintCallable)
    static UNG_AbilityTask_RunEQSQuery* AbilityTask_RunEQSQuery(UGameplayAbility* OwningAbility, UEnvQuery* NewQueryTemplate, TEnumAsByte<EEnvQueryRunMode::Type> RunMode);
    
};

