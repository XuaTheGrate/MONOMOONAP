@tool
extends "res://gg/scripts/game/creatures/bouncy_flower.gd"

func _is_lit_by(area: BrightLightArea) -> bool:
	if not ArchipelagoManager.instance.have_item("Bouncy Flowers"):
		return false
	return super(area)
