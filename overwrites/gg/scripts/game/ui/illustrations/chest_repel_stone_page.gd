extends "res://gg/scripts/game/ui/illustrations/chest_repel_stone_page.gd"

func _on_activated() -> void :
	var ap: ArchipelagoManager = ArchipelagoManager.instance
	if ap.is_shuffle_mechanisms() and not ap.have_item("Repel Stones"):
		return
	is_activated = true
