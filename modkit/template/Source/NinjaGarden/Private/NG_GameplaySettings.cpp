#include "NG_GameplaySettings.h"

UNG_GameplaySettings::UNG_GameplaySettings() {
    this->BloodRequiredToLevel = 145.00f;
    this->AttributePointsPerLevel = 3;
    this->EnemyOnEnemyDamageScalar = 0.75f;
    this->InCombatSpreadRadius = 2000.00f;
    this->SummonAggroMultiplier = 0.75f;
    this->AggroSelectionCutOff = 0.80f;
    this->UseActOfAggressionAsCombatIndicator = false;
    this->AIMovingTargetPoolSize = 40;
    this->Awareness_Always.AddDefaulted(3);
    this->Awareness_Majin.AddDefaulted(9);
    this->Awareness_Attaresh.AddDefaulted(9);
    this->PlayerColorSetups.AddDefaulted(16);
}

FNG_PlayerColorSetup UNG_GameplaySettings::GetPlayerColor(ENG_PlayerColor PlayerColor) {
    return FNG_PlayerColorSetup{};
}

UNG_GameplaySettings* UNG_GameplaySettings::Get() {
    return NULL;
}


