import unreal

FOLDER = "/Game/Mods/SGMod"
tools = unreal.AssetToolsHelpers.get_asset_tools()
for name in ("UnlockCaptions", "DeityStatues", "DeityModels", "DeityIcons"):
    table = tools.create_asset(name, FOLDER, unreal.StringTable, unreal.StringTableFactory())
    unreal.EditorAssetLibrary.save_loaded_asset(table)
    unreal.log("made %s" % table.get_path_name())
