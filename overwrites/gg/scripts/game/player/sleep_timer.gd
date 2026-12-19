extends "res://gg/scripts/game/player/sleep_timer.gd"


func _can_fall_asleep() -> bool:
	return super() and ArchipelagoMod.instance.manager.has_unlocked_sleep()

func set_sleeping() -> void:
	if ArchipelagoMod.instance.manager.has_unlocked_sleep():
		super()
