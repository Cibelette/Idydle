extends Resource

class_name CraftingRecipe

@export var name: String
@export var ingredients: Dictionary
@export var output: String
@export var crafting_time: float

func _init(name: String, ingredients: Dictionary, output: String, crafting_time: float):
    self.name = name
    self.ingredients = ingredients
    self.output = output
    self.crafting_time = crafting_time

func is_valid_recipe() -> bool:
    return ingredients.size() > 0 and output != "" and crafting_time > 0

func get_ingredient_list() -> Array:
    return ingredients.keys()