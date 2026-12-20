#include "NG_MathBlueprintLibrary.h"
#include "Engine/NetDriver.h"
#include "Engine/CurveTable.h"

UNG_MathBlueprintLibrary::UNG_MathBlueprintLibrary() {
}

void UNG_MathBlueprintLibrary::SumOfFloatArray(const TArray<float>& FloatArray, float& Sum, int32 EntriesToSum) {
}

void UNG_MathBlueprintLibrary::GetWeightedRandomIndex(const TArray<float>& FloatArray, int32& Index) {
}

void UNG_MathBlueprintLibrary::GetWeightedIndexOfFloatArray(const TArray<float>& FloatArray, int32& Index, const float Value) {
}

FNG_MovementSpeedOverrides UNG_MathBlueprintLibrary::GetRandomIndexOfMovementSpeedOverride(const TArray<FNG_MovementSpeedOverrides>& Structs, int32& Index) {
    return FNG_MovementSpeedOverrides{};
}

ENG_CardinalDirection UNG_MathBlueprintLibrary::Get2DCardinalDirection(FRotator BaseRotation, FVector Direction) {
    return ENG_CardinalDirection::Forward;
}

FText UNG_MathBlueprintLibrary::FormatMathText(const FText& Text, AActor* Player, int32 Level, UCurveTable* CurveTable) {
    return FText::GetEmpty();
}

bool UNG_MathBlueprintLibrary::CompareInt(int32 A, int32 B, ENG_NumericCompare Operator) {
    return false;
}


