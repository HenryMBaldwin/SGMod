#include "SpawnEnemyParams.h"

FSpawnEnemyParams::FSpawnEnemyParams() {
    this->FromSpawner = NULL;
    this->bAutoInit = false;
    this->bStartInCombat = false;
    this->BloodValue = 0.00f;
    this->Lifetime = 0.00f;
    this->SpawnStateTree = NULL;
    this->MaterialOverride = NULL;
    this->Owner = NULL;
    this->Instigator = NULL;
    this->IdleAnimation = NULL;
    this->bOverrideRewards = false;
    this->bOverrideIsMirrorSummon = false;
    this->IsMirrorSummon = false;
}

