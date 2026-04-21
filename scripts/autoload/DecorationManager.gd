extends Node

# This script manages the placement and properties of decorations in the game.

var decorations = {}

func _ready():
    load_decorations()

func load_decorations():
    # Load decorations from the decorations.json file
    var file = File.new()
    if file.file_exists("res://data/decorations.json"):
        file.open("res://data/decorations.json", File.READ)
        var json = file.get_as_text()
        decorations = JSON.parse(json).result
        file.close()

func place_decoration(decoration_id: String, position: Vector2):
    if decoration_id in decorations:
        var decoration_instance = preload(decorations[decoration_id].scene).instantiate()
        decoration_instance.position = position
        get_parent().add_child(decoration_instance)

func remove_decoration(decoration_instance: Node):
    if decoration_instance.is_in_group("decorations"):
        decoration_instance.queue_free()