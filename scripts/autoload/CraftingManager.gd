extends Node

# This script handles the crafting of decorative items.

var crafting_recipes = {}
var crafted_items = []

func _ready():
    load_crafting_recipes()

func load_crafting_recipes():
    var file = File.new()
    if file.file_exists("res://data/crafting_recipes.json"):
        file.open("res://data/crafting_recipes.json", File.READ)
        crafting_recipes = JSON.parse(file.get_as_text()).result
        file.close()

func craft_item(recipe_name: String):
    if recipe_name in crafting_recipes:
        var recipe = crafting_recipes[recipe_name]
        if can_craft(recipe):
            for resource in recipe.resources:
                ResourceManager.deduct_resource(resource.name, resource.amount)
            crafted_items.append(recipe_name)
            return true
    return false

func can_craft(recipe):
    for resource in recipe.resources:
        if not ResourceManager.has_resource(resource.name, resource.amount):
            return false
    return true

func get_crafted_items():
    return crafted_items