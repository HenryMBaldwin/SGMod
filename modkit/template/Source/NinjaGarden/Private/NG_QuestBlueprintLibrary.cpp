#include "NG_QuestBlueprintLibrary.h"
#include "NG_PlayerState.h"
#include "NG_QuestAsset.h"

UNG_QuestBlueprintLibrary::UNG_QuestBlueprintLibrary() {
}

void UNG_QuestBlueprintLibrary::GetCurrentQuestProgress(ANG_PlayerState* PlayerState, UNG_QuestAsset* Quest, FGameplayTag& QuestPartTag, int32& CurrentPartTagCount, bool& QuestIsStarted, bool& QuestIsCompleted) {
}

TMap<UNG_QuestAsset*, FNG_QuestPart> UNG_QuestBlueprintLibrary::GetActiveQuests(ANG_PlayerState* PlayerState) {
    return TMap<UNG_QuestAsset*, FNG_QuestPart>();
}


