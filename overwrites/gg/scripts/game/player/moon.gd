extends "res://gg/scripts/game/player/moon.gd"

var fake: bool = false
var base_sensitivity_override: float
var moon_action_value_axis_2d_override: Vector2

func _ready() -> void:
	super()
	if fake:
		_precise_position = GameGlobals.moon.global_position
		_current_room = GameGlobals.moon._current_room
		_last_global_position = GameGlobals.moon._last_global_position
		
		collision_layer = 0
		bright_light_area.collision_layer = 0

func get_current_velocity() -> Vector2:
	if fake:
		moon_sensitivity_override = base_sensitivity_override
		if GameGlobals.moon.moon_sensitivity_override > 0:
			moon_sensitivity_override *= GameGlobals.moon.moon_sensitivity_override
	
	# <Vanilla>
	var scale_x: float = viewport_scale_override if viewport_scale_override > 0.0\
	else get_viewport_transform().get_scale().x
	var sensitivity: float = moon_sensitivity_override if moon_sensitivity_override > 0.0\
	else GameSettings.moon_sensitivity
	# </Vanilla>
	if not moon_action_value_axis_2d_override:
		return moon_action.value_axis_2d * scale_x * sensitivity * 25.0	
	return moon_action_value_axis_2d_override * scale_x * sensitivity * 25.0

# Returns the real movement input unless it already got overrided this frame
func get_active_input() -> Vector2:
	if moon_action_value_axis_2d_override:
		return moon_action_value_axis_2d_override
	return moon_action.value_axis_2d

func _process(delta:float) -> void:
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

func set_big_light_on() -> void:
	super()
	if not fake:
		# Also affect the fakes
		for m: Moon in TrapManager.fake_moons:
			m.set_big_light_on()
