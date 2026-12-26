extends "res://gg/scripts/game/player/alternating_blocks_mech.gd"

func _ready() -> void:
	super()
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Mech"):
		ArchipelagoManager.instance.mechanism_unlocked.connect(_on_mechanism_unlocked)
		visible = false
		process_mode = PROCESS_MODE_DISABLED
		
		
		
		
func _on_mechanism_unlocked(item_name: String) -> void:
	if item_name == "Mech":
		ArchipelagoManager.instance.mechanism_unlocked.disconnect(_on_mechanism_unlocked)
		visible = true
		process_mode = PROCESS_MODE_INHERIT
	
