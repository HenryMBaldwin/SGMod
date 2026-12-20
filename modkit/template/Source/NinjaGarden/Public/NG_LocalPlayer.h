#pragma once
#include "CoreMinimal.h"
#include "Engine/LocalPlayer.h"
#include "NG_LocalPlayer.generated.h"

class ANG_PlayerController;
class ANG_PlayerState;
class ANG_Player_Character;
class UNG_LocalPlayer;
class UNG_PrimaryUILayout;
class UNG_SettingsLocal;

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API UNG_LocalPlayer : public ULocalPlayer {
    GENERATED_BODY()
public:
    UNG_LocalPlayer();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_PrimaryUILayout* GetRootUILayout() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_SettingsLocal* GetLocalSettings() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_LocalPlayer* GetLocalPlayerFromState(ANG_PlayerState* InPlayerState);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_LocalPlayer* GetLocalPlayerFromCharacter(ANG_Player_Character* InPlayerCharacter);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_LocalPlayer* GetLocalPlayer(ANG_PlayerController* InPlayerController);
    
};

