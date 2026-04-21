extends Resource

class_name ResourceSystem

var resource_type: String
var amount: int
var production_rate: float
var is_active: bool

func _init(type: String, initial_amount: int, rate: float):
    resource_type = type
    amount = initial_amount
    production_rate = rate
    is_active = true

func produce_resources(delta: float) -> void:
    if is_active:
        amount += int(production_rate * delta)

func get_resource_info() -> Dictionary:
    return {
        "type": resource_type,
        "amount": amount,
        "production_rate": production_rate,
        "is_active": is_active
    }

func activate() -> void:
    is_active = true

func deactivate() -> void:
    is_active = false