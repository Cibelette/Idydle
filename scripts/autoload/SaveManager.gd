extends Node

class_name SaveManager

var save_file_path: String = "user://save_data.json"

func _ready():
    load_game()

func save_game():
    var save_data = {
        "creatures": CreatureManager.get_creature_data(),
        "resources": ResourceManager.get_resource_data(),
        "crafting": CraftingManager.get_crafting_data(),
        "decorations": DecorationManager.get_decoration_data(),
        "happiness": HappinessCalculator.get_happiness_data(),
        "unlocked_creatures": UnlockManager.get_unlocked_creatures()
    }
    
    var file = File.new()
    file.open(save_file_path, File.WRITE)
    file.store_string(JSON.print(save_data))
    file.close()

func load_game():
    var file = File.new()
    if file.file_exists(save_file_path):
        file.open(save_file_path, File.READ)
        var save_data = JSON.parse(file.get_as_text())
        file.close()
        
        if save_data.error == OK:
            CreatureManager.load_creature_data(save_data.result.creatures)
            ResourceManager.load_resource_data(save_data.result.resources)
            CraftingManager.load_crafting_data(save_data.result.crafting)
            DecorationManager.load_decoration_data(save_data.result.decorations)
            HappinessCalculator.load_happiness_data(save_data.result.happiness)
            UnlockManager.load_unlocked_creatures(save_data.result.unlocked_creatures)
        else:
            print("Error loading save data: ", save_data.error)