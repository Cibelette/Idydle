extends Node

class_name CreatureManager

var creatures = []
var unlocked_creatures = []

func _ready():
    load_creatures()

func load_creatures():
    # Load creature data from JSON or other sources
    pass

func spawn_creature(creature_type: String):
    # Logic to spawn a creature of the specified type
    pass

func get_creature_stats(creature_id: int) -> Dictionary:
    # Return stats for a specific creature
    return {}

func unlock_creature(creature_id: int):
    # Logic to unlock a new creature
    if creature_id not in unlocked_creatures:
        unlocked_creatures.append(creature_id)