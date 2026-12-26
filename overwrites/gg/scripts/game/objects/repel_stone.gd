@tool
extends "res://gg/scripts/game/objects/repel_stone.gd"

func _on_activated() -> void :
	if not ArchipelagoManager.instance.have_item("Repel Stones"):
		return
	super()
	
func _ready() -> void :
	# TODO listen to mechanism unlocked signal
	super()
	if not ArchipelagoManager.instance.have_item("Repel Stones"):
		if node_to_activate:
			while not is_instance_valid(node_to_activate.animation_player):
				await get_tree().process_frame
			node_to_activate.hide_now()
			#TODO: we could reactivate it upon receiving the item
