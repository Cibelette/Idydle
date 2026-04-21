extends Control

# This script manages the HUD elements and updates them based on game state.

var resource_label: Label
var happiness_label: Label
var creature_count_label: Label

func _ready():
    resource_label = $ResourceLabel
    happiness_label = $HappinessLabel
    creature_count_label = $CreatureCountLabel
    update_hud()

func update_hud():
    resource_label.text = "Resources: " + str(ResourceManager.get_resources())
    happiness_label.text = "Happiness: " + str(HappinessCalculator.get_average_happiness())
    creature_count_label.text = "Creatures: " + str(CreatureManager.get_creature_count())