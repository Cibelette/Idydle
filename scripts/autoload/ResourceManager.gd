extends Node

class_name ResourceManager

var resources = {}
var resource_production_rate = 1.0

func _ready():
    load_resources()

func load_resources():
    var file = File.new()
    if file.file_exists("res://data/resources.json"):
        file.open("res://data/resources.json", File.READ)
        resources = JSON.parse(file.get_as_text()).result
        file.close()

func produce_resources():
    for resource_name in resources.keys():
        resources[resource_name] += resource_production_rate * get_process_delta_time()

func get_resource_amount(resource_name: String) -> int:
    return resources.get(resource_name, 0)