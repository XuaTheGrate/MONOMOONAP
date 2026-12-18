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

class PageClue:
	var pos: Vector2
	var background: Color
	var color: Color

	func _init(pos: Vector2, background: Color = Color.TRANSPARENT, color: Color = Color("#b39e7b")) -> void:
		self.pos = pos
		self.background = background
		self.color = color

var PAGE_CLUES: Dictionary[int, PageClue] = {
	2: PageClue.new(Vector2(28, 125)), # telescopes
	6: PageClue.new(Vector2(148, 150), Color.TRANSPARENT, Color('#27231b')), # owl const
	10: PageClue.new(Vector2(158,176), Color('#b39e7b'), Color.BLACK), # water wheel
	15: PageClue.new(Vector2(152,181), Color.BLACK), # slide
	28: PageClue.new(Vector2(25,30), Color('#221d17')) # the end
}

const CLUE_SIZE: Vector2i = Vector2i(21, 21)

func randomize_diamond_wall(mesh_book: MeshBook) -> void:
	rng.seed = hash("%s%s_wall" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	## NOTE: can't call numbers.shuffle() with rng instance so setting global seed instead
	seed(rng.seed)

	var diamond_wall_page:ChestDiamondsWallPage = mesh_book.chest_diamonds_wall_page

	# Generate password
	var numbers:Array = range(1 ,19)
	numbers.shuffle()
	var password:Array = numbers.slice(0, 5)
	
	diamond_wall_page.correct_slot_ids.clear()
	for idx:int in password:
		diamond_wall_page.correct_slot_ids.append(idx+5)
	
	# Edit page textures
	for idx:int in PAGE_CLUES:
		var clue: PageClue = PAGE_CLUES[idx]
		var page: BookPage = mesh_book.pages[idx]
		var unlit: Image = page.unlit.get_image()
		var lit: Image = page.lit.get_image()
		
		lit.fill_rect(Rect2i(clue.pos, CLUE_SIZE), clue.background)
		unlit.fill_rect(Rect2i(clue.pos, CLUE_SIZE), clue.background)
		var number:int = password.pop_front()
		var pictogram_texture:Texture2D = load("res://mods-unpacked/MayaXTG-Archipelago/assets/page_hint_%d.png" % number)
		var pictogram: Image = pictogram_texture.get_image()
		
		var square:Image = Image.create_empty(CLUE_SIZE.x, CLUE_SIZE.y, false, Image.Format.FORMAT_RGBA8)
		square.fill_rect(Rect2i(0,0,CLUE_SIZE.x, CLUE_SIZE.y), clue.color)
		
		lit.blend_rect_mask(square, pictogram, Rect2i(Vector2.ZERO, pictogram.get_size()), clue.pos)
		unlit.blend_rect_mask(square, pictogram, Rect2i(Vector2.ZERO, pictogram.get_size()), clue.pos)
		
		var lit_tex: Texture2D = ImageTexture.create_from_image(lit)
		var unlit_tex: Texture2D = ImageTexture.create_from_image(unlit)
		page.lit = lit_tex
		page.unlit = unlit_tex
		#TODO: update red texture if it exists

func randomize_power_switch(mesh_book: MeshBook, castle_power_device: CastlePowerDevice) -> void:
	rng.seed = hash("%s%s_switch" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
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
	
