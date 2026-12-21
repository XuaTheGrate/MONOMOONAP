class_name TrapManager
extends Node

@abstract class Trap:
	var duration: int
	var label: String
	var time_left: float = 0
	@abstract func on_start() -> void
	@abstract func on_stop() -> void
	@abstract func on_process(delta: float) -> void

static var fake_moons: Array[Moon] = []
static var fake_cursors: Array[Node2D] = []

class DrunkMoon extends Trap:
	func _init() -> void:
		duration = 30
		label = "Drunk Moon"
	func on_start() -> void:
		pass
	func on_stop() -> void:
		GameGlobals.moon.moon_sensitivity_override = 0
	func on_process(_delta: float) -> void:
		# Sensitivity shift
		var t: float = Time.get_ticks_msec() / 1000.0
		var freq: float = 1.0 # 2*PI seconds cycle
		var coeff: float = (sin(t * freq) + 1) / 2
		var override: float = lerpf(0.01, 9, coeff)
		GameGlobals.moon.moon_sensitivity_override = override
		
		# Travel direction shift
		var real_input: Vector2 = GameGlobals.moon.get_active_input()

		if not real_input.is_zero_approx():
			var seconds_per_sway: float = 4
			var sway_max_rad: float = 0.6
			freq = (2*PI) / seconds_per_sway
			var theta:float = sin(t * freq)
			var angle:float = lerpf(-1, 1, ease(inverse_lerp(-1, 1, theta), -4)) * sway_max_rad
			var fake_input: Vector2 = real_input.rotated(angle)
			GameGlobals.moon.moon_action_value_axis_2d_override = fake_input
			
			for fake:Moon in TrapManager.fake_moons:
				fake.moon_action_value_axis_2d_override = fake_input

class MultiMoon extends Trap:
	func _init() -> void:
		duration = 30
		label = "Polymoon"
	
	func on_start() -> void:
		if TrapManager.fake_moons:
			return
		for i:int in range(10):
			# World moon
			var fake: Moon = load("res://gg/scenes/game/moon/moon.tscn").instantiate()
			fake.fake = true
			fake.base_sensitivity_override = randf_range(0.15, 2.2)
			fake.position += Vector2(randf_range(-5, 5), randf_range(-5, 5))
			GameGlobals.moon.get_parent().add_child(fake)
			TrapManager.fake_moons.append(fake)

			# Inventory moon
			var cursor: Node2D = GameGlobals.inventory.cursor.duplicate()
			cursor.get_node('Area2D').queue_free()
			GameGlobals.inventory.cursor.get_parent().add_child(cursor)
			TrapManager.fake_cursors.append(cursor)
			
	func on_stop() -> void:
		for fake:Moon in TrapManager.fake_moons:
			if is_instance_valid(fake):
				fake.queue_free()
		TrapManager.fake_moons.clear()
		for fake:Node2D in TrapManager.fake_cursors:
			if is_instance_valid(fake):
				fake.queue_free()
		TrapManager.fake_cursors.clear()

	func on_process(_delta: float) -> void:
		for i:int in range(len(TrapManager.fake_cursors)):
			var cursor: Node2D = TrapManager.fake_cursors[i]
			var moon: Moon = TrapManager.fake_moons[i]
			
			if GameGlobals.moon.is_locked() or GameGlobals.moon._current_room != GameGlobals.room_index:
				cursor.global_position = moon.position_for_map / 16.0 + GameGlobals.map.map_container.global_position
			else:
				cursor.global_position = moon.global_position

			var glow: Node2D = cursor.get_node("LightScaler")
			glow.scale = GameGlobals.inventory.cursor_light_scaler.scale
			glow.modulate = GameGlobals.inventory.cursor_light_scaler.modulate
			var small_light: LightFlicker = glow.get_node("SmallLight")
			small_light.color = GameGlobals.inventory.cursor_light.color
			var sprite: Sprite2D = cursor.get_node("CursorSprite")
			sprite.frame = GameGlobals.inventory.cursor_sprite.frame
			
	
class InvertedMoon extends Trap:
	func _init() -> void:
		duration = 30
		label = 'Inverted Moon'
	func on_start() -> void:
		pass
	func on_stop() -> void:
		pass
	func on_process(_delta: float) -> void:
		# Travel direction inversion
		var real_input: Vector2 = GameGlobals.moon.get_active_input()
		if not real_input.is_zero_approx():
			var fake_input: Vector2 = real_input.rotated(PI)
			GameGlobals.moon.moon_action_value_axis_2d_override = fake_input
			for fake:Moon in TrapManager.fake_moons:
				fake.moon_action_value_axis_2d_override = fake_input
				

class Earthquake extends Trap:
	var shake_amount: int = 40
	func _init() -> void:
		duration = 10
		label = "Earthquake"
	func on_start() -> void:
		GameSignals.cancel_screen_shake.emit()
		GameSignals.screen_shake.emit(shake_amount, time_left + duration, null)
	func on_stop() -> void:
		pass
	func on_process(_delta: float) -> void:
		pass

var _countdown: RichTextLabel
var _traps: Dictionary[int, Trap] = {
	13000: DrunkMoon.new(),
	13001: MultiMoon.new(),
	13002: InvertedMoon.new(),
	13003: Earthquake.new()
}

func _ready() -> void:
	# real moon moves after
	process_priority = -100
	
	# For gui
	var layer:CanvasLayer = CanvasLayer.new()
	layer.layer = 200
	add_child(layer)
	var use_moonscript: bool = ArchipelagoMod.instance.manager.slot_data.get("moon_script_only", false)
	
	var font: Font = ArchipelagoManager.FONT_MOONSCRIPT if use_moonscript else ArchipelagoManager.FONT_MONOGRAM
	var font_size:int = 8 if use_moonscript else 16
	
	_countdown = RichTextLabel.new()
	_countdown.bbcode_enabled = true
	_countdown.fit_content = true
	_countdown.scroll_active = false
	_countdown.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_countdown.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_countdown.add_theme_font_override("normal_font", font)
	_countdown.add_theme_font_size_override("normal_font_size", font_size)
	_countdown.add_theme_constant_override("line_separation", 4)
	_countdown.position = Vector2(8, 8)
	_countdown.size.x = 320
	layer.add_child(_countdown)
	_countdown.text = ""

func trigger(item_id:int) -> void:
	var trap: Trap = _traps[item_id]
	trap.on_start()
	trap.time_left += trap.duration

func _process_countdown(_delta: float) -> void:
	_countdown.text = ""
	for trap:Trap in _traps.values():
		if trap.time_left > 0:
			_countdown.text += "\n%s %ds" % [trap.label, ceil(trap.time_left)]
	_countdown.text = ArchipelagoManager.format_text(_countdown.text)


func _process_traps(delta: float) -> void:
	if GameGlobals.moon == null or GameGlobals.moon.moon_action == null:
		return

	var is_playing: bool = not GameGlobals.showing_pause_menu
	
	for trap:Trap in _traps.values():
		if trap.time_left <= 0:
			continue
		if is_playing:
			trap.time_left -= delta
			if trap.time_left <= 0:
				trap.on_stop()
				continue
		trap.on_process(delta)

func _reset_override()->void:
	GameGlobals.moon.moon_action_value_axis_2d_override = Vector2.ZERO
	for fake: Moon in TrapManager.fake_moons:
		fake.moon_action_value_axis_2d_override = Vector2.ZERO

func _process(delta: float) -> void:
	if not GameGlobals.moon:
		return
	_reset_override()
	_process_traps(delta)
	_process_countdown(delta)
