#pragma once
#include "CoreMinimal.h"
#include "UObject/PrimaryAssetId.h"
#include "GameFramework/SaveGame.h"
#include "GameFramework/OnlineReplStructs.h"
#include "ENG_Difficulty.h"
#include "ENG_Domain.h"
#include "NG_RunInfo.h"
#include "NG_RunSave_PlayerInfo.h"
#include "NG_RunSaveFormat_1.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_RunSaveFormat_1 : public USaveGame {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_RunInfo RunInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName LevelName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LevelIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString LevelOptions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_Domain Domain;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_Difficulty Difficulty;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AwarenessLevel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FPrimaryAssetId> Curses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FUniqueNetIdRepl, FNG_RunSave_PlayerInfo> PlayerInfoMap;
    
    UNG_RunSaveFormat_1();

};

