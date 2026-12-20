#pragma once
#include "CoreMinimal.h"
#include "NG_AggroScoreData.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AggroScoreData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Distance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Damage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Swap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Dynamic;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double LastLoSAt;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsValidTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CurrentScore;
    
    NINJAGARDEN_API FNG_AggroScoreData();
};

