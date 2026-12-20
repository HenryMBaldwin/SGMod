#include "NG_GameSettingListEntrySetting_Discrete.h"

UNG_GameSettingListEntrySetting_Discrete::UNG_GameSettingListEntrySetting_Discrete() {
    this->DiscreteSetting = NULL;
    this->Rotator_SettingValue = NULL;
}

void UNG_GameSettingListEntrySetting_Discrete::SetSelectedOptionIndex(int32 Index) {
}

int32 UNG_GameSettingListEntrySetting_Discrete::GetSelectedOptionIndex() const {
    return 0;
}

TArray<FText> UNG_GameSettingListEntrySetting_Discrete::GetOptions() const {
    return TArray<FText>();
}


