extends "res://gg/scripts/game/player/alternating_blocks_mech.gd"

func _ready() -> void:
	super()
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Mech"):
		while not GameGlobals.current_region:
			await get_tree().process_frame
		destroy()

func respawn() -> void:
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Mech"):
		return
	super()
