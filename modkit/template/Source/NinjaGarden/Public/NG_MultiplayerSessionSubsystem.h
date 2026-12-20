#pragma once
#include "CoreMinimal.h"
#include "Engine/EngineBaseTypes.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "Net/Core/Connection/NetEnums.h"
#include "FindSessionsCallbackProxy.h"
#include "BlueprintLoginStatus.h"
#include "NG_InvalidSessionInviteAcceptedDelegate.h"
#include "NG_LevelLoadingData.h"
#include "NG_MultiplayerOnLoginCompleteDelegate.h"
#include "NG_MultiplayerSessionSubsystem.generated.h"

class APlayerController;
class UNetDriver;
class UWorld;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_MultiplayerSessionSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_MultiplayerOnLoginComplete MultiplayerOnLoginComplete;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_InvalidSessionInviteAccepted InvalidSessionInviteAccepted;
    
    UNG_MultiplayerSessionSubsystem();

    UFUNCTION(BlueprintCallable)
    void StartSession();
    
    UFUNCTION(BlueprintCallable)
    void ShowInviteUI();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void LoginStatusToString(const FBlueprintLoginStatus LoginStatus, FString& Status);
    
    UFUNCTION(BlueprintCallable)
    void JoinSession(FBlueprintSessionResult SessionResult);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsLoggedIn(APlayerController* PlayerController);
    
    UFUNCTION(BlueprintCallable)
    bool HasValidSession();
    
    UFUNCTION(BlueprintCallable)
    void HandleNetworkLagStateChanged(UWorld* World, UNetDriver* Driver, TEnumAsByte<ENetworkLagState::Type> State);
    
    UFUNCTION(BlueprintCallable)
    void HandleNetworkFailureEvent(UWorld* World, UNetDriver* Driver, TEnumAsByte<ENetworkFailure::Type> Failure, const FString& Error);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelLoaded(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable)
    void EndSession();
    
    UFUNCTION(BlueprintCallable)
    bool DestroySession();
    
    UFUNCTION(BlueprintCallable)
    bool CreateSession(int32 NumConnections);
    
    UFUNCTION(BlueprintCallable)
    bool AutoLogin();
    
};

