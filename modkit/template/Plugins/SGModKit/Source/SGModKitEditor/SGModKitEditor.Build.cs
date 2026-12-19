using UnrealBuildTool;

public class SGModKitEditor : ModuleRules
{
	public SGModKitEditor(ReadOnlyTargetRules Target) : base(Target)
	{
		PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
		PublicDependencyModuleNames.AddRange(new[] { "Core", "CoreUObject", "Engine" });
		PrivateDependencyModuleNames.AddRange(new[] { "UnrealEd", "PhysicsUtilities", "PhysicsCore", "AssetRegistry" });
	}
}
