@tool
class_name LiftAP
extends "res://gg/scripts/game/objects/lift.gd"

func _ready() -> void:
	super()
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Pulleys"):
		ArchipelagoManager.instance.mechanism_unlocked.connect(_on_mechanism_unlocked)
		#TODO: give the pulley the chosen "locked" appearance

func _on_mechanism_unlocked(item_name: String) -> void:
	if item_name == "Pulleys":
		moving_platform.process_mode = PROCESS_MODE_INHERIT
		moving_platform.visible = true
		moving_platform.collision_layer = 1
		modulate = Color.WHITE
		ArchipelagoManager.instance.mechanism_unlocked.disconnect(_on_mechanism_unlocked)
	
func set_active() -> void :
	super()
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Pulleys"):
		moving_platform.process_mode = PROCESS_MODE_DISABLED
		moving_platform.visible = false
		moving_platform.collision_layer = 0
