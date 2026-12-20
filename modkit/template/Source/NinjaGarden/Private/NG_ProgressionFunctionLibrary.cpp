#include "NG_ProgressionFunctionLibrary.h"
#include "NG_PlayerState.h"
#include "UObject/Object.h"

UNG_ProgressionFunctionLibrary::UNG_ProgressionFunctionLibrary() {
}

TArray<ANG_PlayerState*> UNG_ProgressionFunctionLibrary::PlayersAtQuestStep(const UObject* WorldContextObject, const FGameplayTag& QuestTag, int32 RequiredValue) {
    return TArray<ANG_PlayerState*>();
}

TArray<ANG_PlayerState*> UNG_ProgressionFunctionLibrary::PlayerNeedsToVisitBlacksmith(const UObject* WorldContextObject) {
    return TArray<ANG_PlayerState*>();
}

void UNG_ProgressionFunctionLibrary::GetProgressionUnlocks(const ANG_PlayerState* PlayerState, FGameplayTag ProgressionTag, TMap<FGameplayTag, int32>& Pending, int32& PendingCount, TMap<FGameplayTag, int32>& Unlocked, int32& UnlockedCount) {
}


