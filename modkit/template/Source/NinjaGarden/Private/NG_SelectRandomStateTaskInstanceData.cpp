#include "NG_SelectRandomStateTaskInstanceData.h"

FNG_SelectRandomStateTaskInstanceData::FNG_SelectRandomStateTaskInstanceData() {
    this->Actor = NULL;
    this->bPseudoRandom = false;
    this->HistoryLength = 0;
    this->PerPreviousActivationScalar = 0.00f;
    this->SelectedState = 0;
}

