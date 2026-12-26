@tool
class_name AcornAP
extends "res://gg/scripts/game/objects/acorn.gd"


func _on_interact_area_interacted(moon: Moon) -> void :
	if not ArchipelagoManager.instance.have_item("Progressive Acorns+Squirrels"):
		return
	super (moon)
