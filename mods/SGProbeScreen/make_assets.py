"""Builds the probe's screen in its Unreal project from the game's widgets. Run it in the editor, then run sgmod pak."""

import unreal

FOLDER = "/Game/Mods/SGProbeScreen"
BUTTON = "/Game/UI/EscapeMenu/W_MenuButton_Base.W_MenuButton_Base_C"
BLUR = "/Game/UI/W_BlurOverlay.W_BlurOverlay_C"
kit = unreal.SGModKitLibrary
tools = unreal.AssetToolsHelpers.get_asset_tools()

for name in ("W_MenuButton_Base", "W_BlurOverlay"):
    problem = kit.make_stand_in(name)
    if problem:
        raise RuntimeError(problem)

# A button of the game's look whose graph has the click event, which is what lets Lua hear a click.
button_factory = unreal.WidgetBlueprintFactory()
button_factory.set_editor_property("parent_class", unreal.load_class(None, BUTTON))
option_button = tools.create_asset("W_PickerButton", FOLDER, unreal.WidgetBlueprint, button_factory)
if not kit.add_event(option_button, "BP_OnClicked"):
    raise RuntimeError("could not add the click event")
unreal.BlueprintEditorLibrary.compile_blueprint(option_button)
unreal.EditorAssetLibrary.save_loaded_asset(option_button)

factory = unreal.WidgetBlueprintFactory()
factory.set_editor_property("parent_class", unreal.load_class(None, "/Script/NinjaGarden.NG_CommonActivatableWidget"))
screen = tools.create_asset("W_Picker", FOLDER, unreal.WidgetBlueprint, factory)


def add(widget_class, name, parent="None"):
    widget = kit.add_widget(screen, widget_class, name, parent)
    if not widget:
        raise RuntimeError("could not add %s" % name)
    return widget


add(unreal.Overlay, "Root")
add(unreal.load_class(None, BLUR), "Blur", "Root")
box = add(unreal.VerticalBox, "Box", "Root")
box.slot.set_editor_property("horizontal_alignment", unreal.HorizontalAlignment.H_ALIGN_CENTER)
box.slot.set_editor_property("vertical_alignment", unreal.VerticalAlignment.V_ALIGN_CENTER)
title = add(unreal.CommonTextBlock, "Title", "Box")
title.set_editor_property("text", unreal.Text("Choose a deity"))
for index, label in enumerate(("Dream", "Heretic", "Tree"), start=1):
    button = add(option_button.generated_class(), "Option%d" % index, "Box")
    button.set_editor_property("bOverride_ButtonText", True)
    button.set_editor_property("ButtonText", unreal.Text(label))

unreal.BlueprintEditorLibrary.compile_blueprint(screen)
# Menu input gives the screen the cursor and the confirm and back actions, as the game's own menus have.
unreal.get_default_object(screen.generated_class()).set_editor_property("InputConfig", unreal.NG_WidgetInputMode.MENU)
unreal.EditorAssetLibrary.save_loaded_asset(screen)
