class_name TrapManager
extends Node

const DRUNK_DURATION: float = 10
var _drunk_time_left: float = 0

var _countdown: Label
var _use_moonscript: bool

func _ready() -> void:
	# For gui
	# TODO: make this a scene
	var layer:CanvasLayer = CanvasLayer.new()
	layer.layer = 200
	add_child(layer)
	_use_moonscript = ArchipelagoMod.instance.manager.slot_data.get("moon_script_only", false)
	var font: Font = ArchipelagoManager.FONT_MOONSCRIPT if _use_moonscript else ArchipelagoManager.FONT_MONOGRAM
	_countdown = Label.new()
	_countdown.add_theme_font_override(&"font", font)
	_countdown.add_theme_font_size_override(&"font_size", 16)
	_countdown.position = Vector2(8, 8)
	layer.add_child(_countdown)
	_countdown.text = "TEST"

func trigger(trap:int) -> void:
	match trap:
		13000:
			# Drunk Moon
			_drunk_time_left += DRUNK_DURATION

func _process_drunk_moon(delta: float) -> void:
	if GameGlobals.moon == null or GameGlobals.moon.moon_action == null:
		return
	
	if _drunk_time_left <= 0:
		return
	
	if not GameGlobals.is_world_in_focus or GameGlobals.showing_pause_menu:
		return

	_drunk_time_left -= delta
	if _drunk_time_left <= 0:
		GameGlobals.moon.moon_sensitivity_override = 0
		return
	
	# Sensitivity shift
	var t: float = DRUNK_DURATION - _drunk_time_left
	var freq: float = 3.5
	var coeff: float = (sin(t * freq) + 1) / 2
	var override: float = lerpf(0.01, 10, coeff)
	GameGlobals.moon.moon_sensitivity_override = override
	
	# Travel direction shift
	var input_velocity: Vector2 = GameGlobals.moon.get_current_velocity()
	if not input_velocity.is_zero_approx():
		input_velocity = input_velocity.rotated(lerp(-2, 2, randf()) * PI / 2)
		GameGlobals.moon._precise_position += delta * input_velocity

func _process_countdown(_delta: float) -> void:
	_countdown.text = ""
	if _drunk_time_left > 0:
		_countdown.text += "\nDrunk Moon %ds" % ceil(_drunk_time_left)
	
	if _use_moonscript:
		_countdown.text = _countdown.text.to_upper()


func _process(delta: float) -> void:
	_process_drunk_moon(delta)
	_process_countdown(delta)
	
