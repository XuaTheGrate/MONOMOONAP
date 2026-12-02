extends "res://gg/scripts/game/player/moon.gd"


func _on_entered_new_room(room_index: Vector2i) -> void:
	if ArchipelagoMod.instance.manager.has_unlocked_offscreen_moon():
		super(room_index)
	else:
		var was_big_light:bool = is_big_light
		if is_locked():
			GameGlobals.moon.force_release()
		is_big_light = false
		super(room_index)
		is_big_light = was_big_light
