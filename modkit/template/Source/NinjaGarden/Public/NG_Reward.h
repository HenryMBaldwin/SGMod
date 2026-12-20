#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameplayTagContainer.h"
#include "NG_Reward.generated.h"

class ANG_Player_Character;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_Reward : public UObject {
    GENERATED_BODY()
public:
    UNG_Reward();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ServerPreGiveRewardToClient(ANG_Player_Character* Player, UPARAM(Ref) FGameplayTagContainer& PendingRewardTags, UPARAM(Ref) FText& PendingRewardText);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ClientOnRewarded(ANG_Player_Character* Player, FGameplayTagContainer Tags, const FText& Text);
    
};

