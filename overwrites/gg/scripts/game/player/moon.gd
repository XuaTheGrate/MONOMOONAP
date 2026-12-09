extends "res://gg/scripts/game/player/moon.gd"

var fake: bool = false

func _ready() -> void:
	super()
	if fake:
		_precise_position = GameGlobals.moon.global_position
		#moon_sensitivity_override = GameSettings.moon_sensitivity * randf_range(0.3, 2.5)
		collision_layer = 0
		bright_light_area.collision_layer = 0

func _on_entered_new_room(room_index: Vector2i) -> void:
	if ArchipelagoManager.instance.has_unlocked_offscreen_moon() or GameGlobals.player.are_eyes_lit():
		super(room_index)
	else:
		var was_big_light:bool = is_big_light
		if is_locked():
			force_release()
		is_big_light = false
		super(room_index)
		is_big_light = was_big_light
