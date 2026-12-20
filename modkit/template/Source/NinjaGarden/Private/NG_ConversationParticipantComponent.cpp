#include "NG_ConversationParticipantComponent.h"
#include "Engine/NetDriver.h"
#include "NG_Player_Character.h"

UNG_ConversationParticipantComponent::UNG_ConversationParticipantComponent(const FObjectInitializer& ObjectInitializer) : Super() {
}

void UNG_ConversationParticipantComponent::ServerTryAbortAllConversations_Implementation() {
}

void UNG_ConversationParticipantComponent::RequestServerAbortAllConversations() {
}

void UNG_ConversationParticipantComponent::NativeOnChoiceNodePickedByUser_Implementation(const ANG_Player_Character* Player, const FGameplayTag EntryTag, const FGameplayTagContainer ChoiceTags) {
}

void UNG_ConversationParticipantComponent::NativeOnActiveConversationAbortedByUser_Implementation(const ANG_Player_Character* Player, const FGameplayTag EntryTag) {
}

UNG_ConversationParticipantComponent* UNG_ConversationParticipantComponent::FindConversationComponent(AActor* Actor) {
    return NULL;
}


