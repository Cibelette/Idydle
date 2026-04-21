extends Node

# UnlockManager is responsible for managing the unlocking of new creatures as the game progresses.

var unlocked_creatures = []

# Call this function to unlock a new creature
func unlock_creature(creature_id: String) -> void:
    if creature_id not in unlocked_creatures:
        unlocked_creatures.append(creature_id)
        print("Unlocked creature: " + creature_id)

# Check if a creature is unlocked
func is_creature_unlocked(creature_id: String) -> bool:
    return creature_id in unlocked_creatures

# Load unlocked creatures from saved data
func load_unlocked_creatures(data: Dictionary) -> void:
    if data.has("unlocked_creatures"):
        unlocked_creatures = data["unlocked_creatures"]

# Save unlocked creatures to data
func save_unlocked_creatures() -> Dictionary:
    return {"unlocked_creatures": unlocked_creatures}