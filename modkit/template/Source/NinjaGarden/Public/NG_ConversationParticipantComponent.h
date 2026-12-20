#pragma once
#include "CoreMinimal.h"
#include "ConversationParticipantComponent.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_OnActiveConversationAbortedByUserDelegate.h"
#include "NG_OnChoiceNodePickedByUserDelegate.h"
#include "NG_ConversationParticipantComponent.generated.h"

class AActor;
class ANG_Player_Character;
class UNG_ConversationParticipantComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_ConversationParticipantComponent : public UConversationParticipantComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnChoiceNodePickedByUser OnChoiceNodePickedByUser;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnActiveConversationAbortedByUser OnActiveConversationAbortedByUser;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag DefaultTag;
    
public:
    UNG_ConversationParticipantComponent(const FObjectInitializer& ObjectInitializer);

protected:
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerTryAbortAllConversations();
    
public:
    UFUNCTION(BlueprintCallable)
    void RequestServerAbortAllConversations();
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void NativeOnChoiceNodePickedByUser(const ANG_Player_Character* Player, const FGameplayTag EntryTag, const FGameplayTagContainer ChoiceTags);
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void NativeOnActiveConversationAbortedByUser(const ANG_Player_Character* Player, const FGameplayTag EntryTag);
    
    UFUNCTION(BlueprintCallable)
    static UNG_ConversationParticipantComponent* FindConversationComponent(AActor* Actor);
    
};

