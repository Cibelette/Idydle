extends Node

class_name Creature

# Properties
var creature_type: String
var farming_speed: float
var happiness_level: int
var is_unlocked: bool

# Signals
signal happiness_changed(new_happiness)

# Constructor
func _init(type: String, speed: float, happiness: int, unlocked: bool):
    creature_type = type
    farming_speed = speed
    happiness_level = happiness
    is_unlocked = unlocked

# Method to update happiness
func update_happiness(amount: int):
    happiness_level += amount
    emit_signal("happiness_changed", happiness_level)

# Method to unlock the creature
func unlock():
    is_unlocked = true

# Method to get creature info
func get_info() -> Dictionary:
    return {
        "type": creature_type,
        "farming_speed": farming_speed,
        "happiness_level": happiness_level,
        "is_unlocked": is_unlocked
    }