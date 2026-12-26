@tool
class_name LiftAP
extends "res://gg/scripts/game/objects/lift.gd"

func _ready() -> void:
	super()
	ArchipelagoManager.instance.mechanism_unlocked.connect(_on_mechanism_unlocked)
	if not ArchipelagoManager.instance.have_item("Pulleys"):
		#TODO: give the pulley the chosen "locked" appearance
		pass

func _on_mechanism_unlocked(item_name: String) -> void:
	if item_name == "Pulleys":
		moving_platform.process_mode = PROCESS_MODE_INHERIT
		moving_platform.visible = true
		moving_platform.collision_layer = 1
		modulate = Color.WHITE
		ArchipelagoManager.instance.mechanism_unlocked.disconnect(_on_mechanism_unlocked)
	
func set_active() -> void :
	super()
	if not ArchipelagoManager.instance.have_item("Pulleys"):
		moving_platform.process_mode = PROCESS_MODE_DISABLED
		moving_platform.visible = false
		moving_platform.collision_layer = 0
