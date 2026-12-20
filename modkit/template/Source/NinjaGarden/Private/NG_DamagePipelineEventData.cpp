#include "NG_DamagePipelineEventData.h"

UNG_DamagePipelineEventData::UNG_DamagePipelineEventData() {
}

void UNG_DamagePipelineEventData::GetGrantedTags(FGameplayTagContainer& GrantedTags) const {
}

FNG_GameplayEffectContext UNG_DamagePipelineEventData::GetContextCopy() {
    return FNG_GameplayEffectContext{};
}

void UNG_DamagePipelineEventData::GetAssetTags(FGameplayTagContainer& AssetTags) const {
}

void UNG_DamagePipelineEventData::AddGrantedTags(const FGameplayTagContainer NewGameplayTags) const {
}

void UNG_DamagePipelineEventData::AddDynamicAssetTags(const FGameplayTagContainer NewGameplayTags) const {
}


