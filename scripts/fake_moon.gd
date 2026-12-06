extends Moon

#var speed: float = randf_range(0.3, 2.5)

func _ready() -> void:
	super()

	collision_layer = 0
	bright_light_area.collision_layer = 0
	bright_light_area.collision_mask = 0

	_precise_position = GameGlobals.moon.global_position
	moon_sensitivity_override = randf_range(0.3, 2.5)



func _process(delta: float) -> void:
	super(delta)
