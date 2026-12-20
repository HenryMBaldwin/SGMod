#include "NG_MultiplayerSessionSubsystem.h"
#include "GameFramework/PlayerController.h"
#include "Engine/NetDriver.h"
#include "Engine/Blueprint.h"

UNG_MultiplayerSessionSubsystem::UNG_MultiplayerSessionSubsystem() {
}

void UNG_MultiplayerSessionSubsystem::StartSession() {
}

void UNG_MultiplayerSessionSubsystem::ShowInviteUI() {
}

void UNG_MultiplayerSessionSubsystem::LoginStatusToString(const FBlueprintLoginStatus LoginStatus, FString& Status) {
}

void UNG_MultiplayerSessionSubsystem::JoinSession(FBlueprintSessionResult SessionResult) {
}

bool UNG_MultiplayerSessionSubsystem::IsLoggedIn(APlayerController* PlayerController) {
    return false;
}

bool UNG_MultiplayerSessionSubsystem::HasValidSession() {
    return false;
}

void UNG_MultiplayerSessionSubsystem::HandleNetworkLagStateChanged(UWorld* World, UNetDriver* Driver, TEnumAsByte<ENetworkLagState::Type> State) {
}

void UNG_MultiplayerSessionSubsystem::HandleNetworkFailureEvent(UWorld* World, UNetDriver* Driver, TEnumAsByte<ENetworkFailure::Type> Failure, const FString& Error) {
}

void UNG_MultiplayerSessionSubsystem::HandleLevelLoaded(FNG_LevelLoadingData CurrentLevel) {
}

void UNG_MultiplayerSessionSubsystem::EndSession() {
}

bool UNG_MultiplayerSessionSubsystem::DestroySession() {
    return false;
}

bool UNG_MultiplayerSessionSubsystem::CreateSession(int32 NumConnections) {
    return false;
}

bool UNG_MultiplayerSessionSubsystem::AutoLogin() {
    return false;
}


