#include "SGModKitLibrary.h"

#include "EdGraph/EdGraph.h"
#include "Engine/Blueprint.h"
#include "K2Node_Event.h"
#include "Kismet2/BlueprintEditorUtils.h"
#include "Kismet2/KismetEditorUtilities.h"

#include "AssetRegistry/AssetRegistryModule.h"
#include "Engine/SkeletalMesh.h"
#include "PhysicsAssetUtils.h"
#include "PhysicsEngine/PhysicsAsset.h"
#include "PhysicsEngine/PhysicsConstraintTemplate.h"
#include "PhysicsEngine/SkeletalBodySetup.h"
#include "UObject/Package.h"

namespace
{
	FTransform ComponentSpaceRefPose(const FReferenceSkeleton& Skeleton, int32 BoneIndex)
	{
		FTransform Result = FTransform::Identity;
		for (int32 Index = BoneIndex; Index != INDEX_NONE; Index = Skeleton.GetParentIndex(Index))
		{
			Result = Result * Skeleton.GetRefBonePose()[Index];
		}
		return Result;
	}
}

UPhysicsAsset* USGModKitLibrary::CreatePhysicsAsset(USkeletalMesh* Mesh, const FString& AssetPath, const FSGModKitPhysicsSettings& Settings)
{
	if (!Mesh)
	{
		return nullptr;
	}
	UPackage* Package = CreatePackage(*AssetPath);
	UPhysicsAsset* Asset = NewObject<UPhysicsAsset>(Package, *FPackageName::GetShortName(AssetPath), RF_Public | RF_Standalone | RF_Transactional);

	FPhysAssetCreateParams Params;
	Params.MinBoneSize = 0.f;
	Params.bBodyForAll = true;
	Params.bCreateConstraints = true;
	Params.bDisableCollisionsByDefault = true;
	Params.AngularConstraintMode = ACM_Limited;
	Params.GeomType = EFG_Sphyl;
	Params.VertWeight = EVW_DominantWeight;

	FText Error;
	if (!FPhysicsAssetUtils::CreateFromSkeletalMesh(Asset, Mesh, Params, Error, true, false))
	{
		UE_LOG(LogTemp, Error, TEXT("SGModKit: physics asset failed: %s"), *Error.ToString());
		return nullptr;
	}

	int32 CollisionBodyIndex = INDEX_NONE;
	for (int32 BodyIndex = 0; BodyIndex < Asset->SkeletalBodySetups.Num(); ++BodyIndex)
	{
		USkeletalBodySetup* Body = Asset->SkeletalBodySetups[BodyIndex];
		Body->DefaultInstance.LinearDamping = Settings.LinearDamping;
		Body->DefaultInstance.AngularDamping = Settings.AngularDamping;
		if (Settings.KinematicBones.Contains(Body->BoneName))
		{
			Body->PhysicsType = PhysType_Kinematic;
		}
		if (Body->BoneName == Settings.CollisionBone && Settings.CollisionRadius > 0.f)
		{
			const int32 BoneIndex = Mesh->GetRefSkeleton().FindBoneIndex(Body->BoneName);
			FKSphereElem Sphere(Settings.CollisionRadius);
			Sphere.Center = ComponentSpaceRefPose(Mesh->GetRefSkeleton(), BoneIndex).InverseTransformPosition(Settings.CollisionCenter);
			Body->AggGeom.EmptyElements();
			Body->AggGeom.SphereElems.Add(Sphere);
			CollisionBodyIndex = BodyIndex;
		}
	}
	if (CollisionBodyIndex != INDEX_NONE)
	{
		for (int32 BodyIndex = 0; BodyIndex < Asset->SkeletalBodySetups.Num(); ++BodyIndex)
		{
			if (BodyIndex != CollisionBodyIndex)
			{
				Asset->EnableCollision(CollisionBodyIndex, BodyIndex);
			}
		}
	}

	for (UPhysicsConstraintTemplate* Constraint : Asset->ConstraintSetup)
	{
		FConstraintInstance& Instance = Constraint->DefaultInstance;
		Instance.SetAngularSwing1Limit(ACM_Limited, Settings.SwingLimitDegrees);
		Instance.SetAngularSwing2Limit(ACM_Limited, Settings.SwingLimitDegrees);
		Instance.SetAngularTwistLimit(ACM_Limited, Settings.TwistLimitDegrees);
		if (Settings.DriveStiffness > 0.f)
		{
			Instance.SetAngularDriveMode(EAngularDriveMode::SLERP);
			Instance.SetOrientationDriveSLERP(true);
			Instance.SetAngularVelocityDriveSLERP(true);
			Instance.SetAngularDriveAccelerationMode(true);
			Instance.SetAngularDriveParams(Settings.DriveStiffness, Settings.DriveDamping, 0.f);
		}
		Constraint->SetDefaultProfile(Instance);
	}
	Asset->UpdateBodySetupIndexMap();
	Asset->UpdateBoundsBodiesArray();
	Asset->MarkPackageDirty();
	Mesh->MarkPackageDirty();
	FAssetRegistryModule::AssetCreated(Asset);
	return Asset;
}

FString USGModKitLibrary::DescribeClass(UClass* Class)
{
	FString Text;
	if (!Class)
	{
		return Text;
	}
	for (FProperty* Property = Class->PropertyLink; Property && Property->GetOwnerClass() == Class; Property = Property->PropertyLinkNext)
	{
		Text += Property->GetName() + TEXT(" ");
	}
	Text += TEXT("|");
	for (TFieldIterator<UFunction> Function(Class, EFieldIteratorFlags::ExcludeSuper); Function; ++Function)
	{
		Text += TEXT(" ") + Function->GetName();
	}
	return Text;
}

bool USGModKitLibrary::AddEvent(UBlueprint* Blueprint, FName Event)
{
	UEdGraph* Graph = Blueprint ? FBlueprintEditorUtils::FindEventGraph(Blueprint) : nullptr;
	UClass* Parent = Blueprint ? Blueprint->ParentClass.Get() : nullptr;
	if (!Graph || !Parent || !Parent->FindFunctionByName(Event))
	{
		return false;
	}
	int32 Y = Graph->Nodes.Num() * 200;
	UK2Node_Event* Node = FKismetEditorUtilities::AddDefaultEventNode(Blueprint, Graph, Event, Parent, Y);
	if (!Node)
	{
		return false;
	}
	Node->SetEnabledState(ENodeEnabledState::Enabled, true);
	FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(Blueprint);
	return true;
}
