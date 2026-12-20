using UnrealBuildTool;

public class ModKitEditorTarget : TargetRules
{
	public ModKitEditorTarget(TargetInfo Target) : base(Target)
	{
		Type = TargetType.Editor;
		DefaultBuildSettings = BuildSettingsVersion.Latest;
		IncludeOrderVersion = EngineIncludeOrderVersion.Latest;
		ExtraModuleNames.AddRange(new[] { "ModKit", "GameSettings", "NinjaGarden" });
	}
}
