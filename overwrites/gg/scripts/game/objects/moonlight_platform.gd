@tool
extends "res://gg/scripts/game/objects/moonlight_platform.gd"

func set_solid()-> void:
	if not ArchipelagoManager.instance.have_item("Moonlight Platforms"):
		return
	super()
