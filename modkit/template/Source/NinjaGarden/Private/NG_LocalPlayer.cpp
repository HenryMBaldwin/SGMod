#include "NG_LocalPlayer.h"
#include "NG_PlayerController.h"
#include "NG_PlayerState.h"
#include "NG_Player_Character.h"
#include "NG_PrimaryUILayout.h"
#include "NG_SettingsLocal.h"

UNG_LocalPlayer::UNG_LocalPlayer() {
}

UNG_PrimaryUILayout* UNG_LocalPlayer::GetRootUILayout() const {
    return NULL;
}

UNG_SettingsLocal* UNG_LocalPlayer::GetLocalSettings() const {
    return NULL;
}

UNG_LocalPlayer* UNG_LocalPlayer::GetLocalPlayerFromState(ANG_PlayerState* InPlayerState) {
    return NULL;
}

UNG_LocalPlayer* UNG_LocalPlayer::GetLocalPlayerFromCharacter(ANG_Player_Character* InPlayerCharacter) {
    return NULL;
}

UNG_LocalPlayer* UNG_LocalPlayer::GetLocalPlayer(ANG_PlayerController* InPlayerController) {
    return NULL;
}


