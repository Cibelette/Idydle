extends Control

# This script manages the crafting UI and interactions.

var crafting_manager: CraftingManager

func _ready():
    crafting_manager = get_node("/root/CraftingManager")
    update_crafting_ui()

func update_crafting_ui():
    # Update the UI elements to reflect available crafting recipes and resources
    pass

func on_craft_button_pressed(recipe_id: String):
    if crafting_manager.can_craft(recipe_id):
        crafting_manager.craft(recipe_id)
        update_crafting_ui()
    else:
        show_error_message("Not enough resources to craft this item.")

func show_error_message(message: String):
    # Display an error message to the player
    pass

func on_recipe_selected(recipe_id: String):
    # Update the UI to show details of the selected recipe
    pass