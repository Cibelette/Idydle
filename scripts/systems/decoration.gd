extends Node

class_name Decoration

# Properties of the decoration
var name: String
var type: String
var happiness_bonus: int
var placement_cost: int

# Called when the decoration is initialized
func _ready():
    # Initialization code can go here
    pass

# Function to place the decoration in the game world
func place_decoration(position: Vector2):
    # Logic to place the decoration at the specified position
    pass

# Function to calculate the happiness bonus provided by this decoration
func get_happiness_bonus() -> int:
    return happiness_bonus

# Function to get the cost of placing this decoration
func get_placement_cost() -> int:
    return placement_cost