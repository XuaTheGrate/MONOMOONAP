@tool
class_name AcornAP
extends "res://gg/scripts/game/objects/acorn.gd"


func _on_interact_area_interacted(moon: Moon) -> void :
	if not ArchipelagoManager.instance.has_unlocked_acorns():
		return
	super (moon)
