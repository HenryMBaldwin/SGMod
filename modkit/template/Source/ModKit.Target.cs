using UnrealBuildTool;

public class ModKitTarget : TargetRules
{
	public ModKitTarget(TargetInfo Target) : base(Target)
	{
		Type = TargetType.Game;
		DefaultBuildSettings = BuildSettingsVersion.Latest;
		IncludeOrderVersion = EngineIncludeOrderVersion.Latest;
		ExtraModuleNames.AddRange(new[] { "ModKit", "GameSettings", "NinjaGarden" });
	}
}
