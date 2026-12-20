#pragma once
#include "CoreMinimal.h"
#include "EnvironmentQuery/EnvQueryTest.h"
#include "NG_EnvQueryTest_Group_LineOfSight.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_EnvQueryTest_Group_LineOfSight : public UEnvQueryTest {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool UseFriendlies;
    
public:
    UNG_EnvQueryTest_Group_LineOfSight();

};

