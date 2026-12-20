#include "NG_AnimInstance.h"

UNG_AnimInstance::UNG_AnimInstance() {
    this->StunStartSequence = NULL;
    this->StunLoopSequence = NULL;
    this->StunEndSequence = NULL;
    this->YawDeltaSpeedLeanAngleScalar = 1.00f;
    this->AimOffsetReferenceBone = TEXT("neck_01");
    this->MontageSlotName = TEXT("DefaultSlot");
    this->AimOffsetTargetOverride = NULL;
    this->FootPlant_Left_Bone = TEXT("ball_l");
    this->FootPlant_Right_Bone = TEXT("ball_r");
    this->SuspendMesh = false;
    this->HitStop_Alpha = 0.00f;
    this->ShouldUseFullBodySlot = true;
    this->GroundDistance = -1.00f;
    this->YawDeltaSpeed = 0.00f;
    this->LeanAngle = 0.00f;
    this->ScaledGroundDistance = -1.00f;
    this->Velocity2D = 0.00f;
    this->ScaledVelocity2D = 0.00f;
    this->MoveDirection = 0.00f;
    this->AimOffset2D = 0.00f;
    this->AimOffsetYaw = 0.00f;
    this->AimOffsetPitch = 0.00f;
    this->InCombat = false;
    this->MontageIsPlaying = false;
    this->NormalizedAcceleration = 0.00f;
    this->CharacterMovement = NULL;
}

TEnumAsByte<ERootMotionMode::Type> UNG_AnimInstance::GetRootMotionMode() {
    return ERootMotionMode::NoRootMotionExtraction;
}

void UNG_AnimInstance::AnimNotify_AN_FootPlant_Right() const {
}

void UNG_AnimInstance::AnimNotify_AN_FootPlant_Left() const {
}

void UNG_AnimInstance::AnimNotify_AN_FootPlant() const {
}


