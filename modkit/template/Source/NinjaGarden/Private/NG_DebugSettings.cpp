#include "NG_DebugSettings.h"
#include "NG_DebugSettingsItem.h"

UNG_DebugSettings::UNG_DebugSettings() {
    this->DebugEnableDebugOptions = false;
    this->DebugPlayerMaxHealth = 0.00f;
    this->DebugPlayerMaxEnergy = 0.00f;
    this->DebugPlayerMoveSpeed = 0.00f;
    this->DebugPlayerEnergyRegen = 0.00f;
    this->DebugPlayerCritChance = 0.00f;
    this->DebugPlayerCooldownRate = 1.00f;
    this->DebugPlayerDamageImmunity = false;
    this->DebugPlayerFatigueDamageImmunity = false;
    this->DebugNPCDamageImmunity = false;
    this->DebugNPCFatigueDamageImmunity = false;
    this->DebugPlayerOutgoingDamageMultiplier = 1.00f;
    this->DebugPlayerBaseDamageMultiplier = 1.00f;
    this->DebugPlayerBaseFatigueDamageMultiplier = 1.00f;
    this->DebugPlayerBlood = 0;
    this->DebugNPCBaseDamageMultiplier = 1.00f;
    this->DebugNPCBaseFatigueDamageMultiplier = 1.00f;
    this->DebugNPCForceIdleStateTree = false;
    this->DebugNPCForceABP = false;
    this->DebugNumPlayersOverride = -1;
    this->DebugIgnoreItemProgressionTags = false;
    this->DebugEnableAllLevels = false;
    this->DebugIsDemo = false;
    this->DebugAwarenessLevel = -1;
    this->DebugOnlineSessionConnections = -1;
    this->DebugForceEnableDLCColors = false;
}

void UNG_DebugSettings::SetDebugSettingsValue(const FString& Key, const FString& Value) {
}

void UNG_DebugSettings::ResetAllDebugSettingsToDefaults() {
}

int32 UNG_DebugSettings::GetNumPlayersOverride() {
    return 0;
}

bool UNG_DebugSettings::GetIgnoreItemProgressionTags() {
    return false;
}

bool UNG_DebugSettings::GetEnableDebugOptions() {
    return false;
}

bool UNG_DebugSettings::GetEnableAllLevels() {
    return false;
}

void UNG_DebugSettings::GetDebugSettingsItems(TArray<UNG_DebugSettingsItem*>& Items) {
}


