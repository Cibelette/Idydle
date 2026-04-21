extends Node

class_name HappinessCalculator

var happiness_scores = {}

func _ready():
    # Initialize happiness scores for creatures
    happiness_scores = {
        "creature_type_1": 0,
        "creature_type_2": 0,
        # Add more creature types as needed
    }

func calculate_happiness(creature_type: String, nearby_decorations: Array) -> int:
    var happiness = 0
    
    # Calculate happiness based on nearby decorations
    for decoration in nearby_decorations:
        happiness += get_decoration_happiness(decoration)

    # Update the happiness score for the creature type
    happiness_scores[creature_type] = happiness
    return happiness

func get_decoration_happiness(decoration: String) -> int:
    # Define happiness values for different decorations
    match decoration:
        "decoration_type_1":
            return 5
        "decoration_type_2":
            return 10
        # Add more decoration types and their happiness values as needed
        _:
            return 0

func get_happiness_score(creature_type: String) -> int:
    return happiness_scores.get(creature_type, 0)