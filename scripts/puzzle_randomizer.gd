class_name PuzzleRandomizer
extends Node

var rng: RandomNumberGenerator
const LED_ON: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/power_switch_led_on.png")
const LED_OFF: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/power_switch_led_off.png")
const LED_LIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/power_switch_led_lit.png")

const LED_POSITIONS_TOP: Array[Vector2] = [Vector2(26,155),Vector2(42,140),Vector2(64,136),Vector2(86,140),Vector2(102,155)]
const LED_POSITIONS_BOT: Array[Vector2] = [Vector2(102,184),Vector2(86,199),Vector2(64,204),Vector2(42,199),Vector2(26,184)]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng = RandomNumberGenerator.new()

func randomize_power_switch(mesh_book: MeshBook, castle_power_device: CastlePowerDevice) -> void:
	rng.seed = hash("%s%s" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	var top_count:int = castle_power_device.top_target
	var bot_count:int = castle_power_device.bottom_target
	while top_count == castle_power_device.top_target and bot_count == castle_power_device.bottom_target:
		top_count = rng.randi_range(1,5)
		bot_count = rng.randi_range(1,5)
	
	var page: BookPage = mesh_book.pages[5]
	var unlit: Image = page.unlit.get_image()
	var lit: Image = page.lit.get_image()
	var off: Image = LED_OFF.get_image()
	var on: Image = LED_ON.get_image()
	var blue: Image = LED_LIT.get_image()
	
	var idx:int = 0
	for v:Vector2 in LED_POSITIONS_TOP:
		if idx >= top_count:
			unlit.blend_rect(off, Rect2i(Vector2.ZERO, off.get_size()), v)
			lit.blend_rect(off, Rect2i(Vector2.ZERO, off.get_size()), v)
		else:
			unlit.blend_rect(on, Rect2i(Vector2.ZERO, on.get_size()), v)
			lit.blend_rect(blue, Rect2i(Vector2.ZERO, blue.get_size()), v)
		idx += 1
	idx = 0
	for v:Vector2 in LED_POSITIONS_BOT:
		if idx >= bot_count:
			unlit.blend_rect(off, Rect2i(Vector2.ZERO, off.get_size()), v)
			lit.blend_rect(off, Rect2i(Vector2.ZERO, off.get_size()), v)
		else:
			unlit.blend_rect(on, Rect2i(Vector2.ZERO, on.get_size()), v)
			lit.blend_rect(blue, Rect2i(Vector2.ZERO, blue.get_size()), v)
		idx += 1
	
	
	var lit_tex: Texture2D = ImageTexture.create_from_image(lit)
	var unlit_tex: Texture2D = ImageTexture.create_from_image(unlit)
	page.lit = lit_tex
	page.unlit = unlit_tex
	
	castle_power_device.bottom_target = bot_count
	castle_power_device.top_target = top_count
	
