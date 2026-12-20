#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "ENG_ChallengeRoomSize.h"
#include "NG_ChallengeRoomData.generated.h"

class AActor;
class UWorld;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ChallengeRoomData : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UWorld> LevelSoftRef;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_ChallengeRoomSize Size;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<AActor> OptionalLogic;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Weight;
    
    FNG_ChallengeRoomData();
};

