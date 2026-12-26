@tool
extends "res://gg/scripts/game/objects/repel_stone.gd"

func _ready() -> void :
	super()
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Repel Stones"):
		ArchipelagoManager.instance.mechanism_unlocked.connect(_on_mechanism_unlocked)
		if node_to_activate:
			while not is_instance_valid(node_to_activate.animation_player):
				await get_tree().process_frame
			node_to_activate.hide_now()


func _on_mechanism_unlocked(item_name: String) -> void:
	if item_name == "Repel Stones":
		ArchipelagoManager.instance.mechanism_unlocked.disconnect(_on_mechanism_unlocked)
		RepelStone._emit_field_change.call_deferred()
		
	
	
func _on_activated() -> void :
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Repel Stones"):
		return
	super()
	
