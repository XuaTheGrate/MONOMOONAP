extends "res://gg/scripts/game/player/moon.gd"

var fake: bool = false
var base_sensitivity_override: float


func _ready() -> void:
	super()
	if fake:
		_precise_position = GameGlobals.moon.global_position
		collision_layer = 0
		bright_light_area.collision_layer = 0

func get_current_velocity() -> Vector2:
	if fake:
		moon_sensitivity_override = base_sensitivity_override * GameGlobals.moon.moon_sensitivity_override
	return super()


func _process(delta:float) -> void:
	if fake:
		moon_sensitivity_override = base_sensitivity_override * GameGlobals.moon.moon_sensitivity_override
	super(delta)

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
