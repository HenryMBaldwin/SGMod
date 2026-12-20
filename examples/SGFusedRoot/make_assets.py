"""Builds the example's effect and item in its Unreal project. Run it in the editor, then run sgmod pak."""

import unreal

FOLDER = "/Game/Mods/SGFusedRoot"
ATTRIBUTES = "/Script/NinjaGarden.NG_PlayerAttributeSet"
tools = unreal.AssetToolsHelpers.get_asset_tools()

factory = unreal.BlueprintFactory()
factory.set_editor_property("parent_class", unreal.load_class(None, "/Script/NinjaGarden.NG_Item_GameplayEffect"))
effect = tools.create_asset("GE_FusedRoot", FOLDER, unreal.Blueprint, factory)


def modifier(attribute, amount):
    info = unreal.GameplayModifierInfo()
    info.import_text(
        '(Attribute=(AttributeName="%s",Attribute=%s:%s,AttributeOwner="/Script/CoreUObject.Class\'%s\'"),'
        "ModifierOp=Additive,ModifierMagnitude=(MagnitudeCalculationType=ScalableFloat,"
        "ScalableFloatMagnitude=(Value=%f)))" % (attribute, ATTRIBUTES, attribute, ATTRIBUTES, amount)
    )
    return info


defaults = unreal.get_default_object(effect.generated_class())
defaults.set_editor_property("modifiers", [modifier("Swiftness", 3.0), modifier("Strength", 2.0)])
unreal.BlueprintEditorLibrary.compile_blueprint(effect)
unreal.EditorAssetLibrary.save_loaded_asset(effect)

item_factory = unreal.DataAssetFactory()
item_factory.set_editor_property("data_asset_class", unreal.load_class(None, "/Script/NinjaGarden.NG_ItemAsset"))
item = tools.create_asset("Item_FusedRoot", FOLDER, None, item_factory)
item.set_editor_property("item_name", unreal.Text("Fused Root"))
item.set_editor_property("item_description", unreal.Text("Gain <Math>3</> Dexterity and <Math>2</> Strength."))
item.set_editor_property("price", 300)
item.set_editor_property("gameplay_effect", effect.generated_class())
unreal.EditorAssetLibrary.save_loaded_asset(item)
