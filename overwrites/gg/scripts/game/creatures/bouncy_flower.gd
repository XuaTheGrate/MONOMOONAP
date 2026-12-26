@tool
extends "res://gg/scripts/game/creatures/bouncy_flower.gd"

func _is_lit_by(area: BrightLightArea) -> bool:
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_item("Bouncy Flowers"):
		return false
	return super(area)
