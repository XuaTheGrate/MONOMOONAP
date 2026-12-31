class_name PuzzleRandomizer
extends Node

var rng: RandomNumberGenerator
const LED_ON: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/power_switch_led_on.png")
const LED_OFF: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/power_switch_led_off.png")
const LED_LIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/power_switch_led_lit.png")

const LED_POSITIONS_TOP: Array[Vector2] = [Vector2(26,155),Vector2(42,140),Vector2(64,136),Vector2(86,140),Vector2(102,155)]
const LED_POSITIONS_BOT: Array[Vector2] = [Vector2(102,184),Vector2(86,199),Vector2(64,204),Vector2(42,199),Vector2(26,184)]

const PUZZLE_1_CORNERS: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/corners.png")
const PUZZLE_1_HORIZ: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/horiz.png")
const PUZZLE_1_VERT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/vert.png")
const PUZZLE_1_CORNERS_UNLIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/corners-unlit.png")
const PUZZLE_1_HORIZ_UNLIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/horiz-unlit.png")
const PUZZLE_1_VERT_UNLIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/vert-unlit.png")
const PUZZLE_1_CORNERS_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/corners-normal.png")
const PUZZLE_1_HORIZ_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/horiz-normal.png")
const PUZZLE_1_VERT_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/vert-normal.png")

const PUZZLE_2_LEFT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/intersect-puzzle.png")
const PUZZLE_2_LEFT_UNLIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/intersect-puzzle-unlit.png")
const PUZZLE_2_LEFT_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/intersect-puzzle-normal.png")

const PUZZLE_3_BOX: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/shrine-box-hint.png")
const PUZZLE_3_BOX_UNLIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/shrine-box-hint-unlit.png")
const PUZZLE_3_BOX_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/shrine-box-hint-normal.png")


const PUZZLE_4_XORS: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/xor.png")
const PUZZLE_4_XORS_UNLIT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/xor-unlit.png")
const PUZZLE_4_XORS_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/xor-normal.png")

const PUZZLE_7_HINT: Texture2D = preload("res://gg/textures/ui/items/book/illustrations/riddles-hint-completed-lit.png")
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
		var pictogram_texture:Texture2D = load("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/page_hint_%d.png" % number)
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

func place_debug_point(img: Image, cur:Vector2i, col: Color = Color('00ff00'))->void:
	var S:int = 4
	for y:int in range(S):
		for x:int in range(S):
			img.set_pixel(cur.x + x - S / 2, cur.y + y - S / 2, col)
	

class ImageGroup:
	var _lit:Image
	var _unlit:Image
	var _normal:Image
	var _sprite: Sprite2D
	var _mat: ShaderMaterial
	
	var _img_map:Dictionary[String, Image] = {}
	
	func _init(sprite: Sprite2D) -> void:
		_lit = sprite.texture.get_image()
		_mat = sprite.material
		_unlit = _mat.get_shader_parameter("unlit_texture").get_image()
		_normal = _mat.get_shader_parameter("normalmap").get_image()
		_sprite = sprite
		
	func fill_rect(rect:Rect2i, col:Color) -> void:
		_lit.fill_rect(rect, col)
		_unlit.fill_rect(rect, col)
		_normal.fill_rect(rect, col)

	func fill_rects(rect:Rect2i, cols:Array[Color]) -> void:
		_lit.fill_rect(rect, cols[0])
		_unlit.fill_rect(rect, cols[1])
		_normal.fill_rect(rect, cols[2])
	
	func set_pixels(pos:Vector2i, cols: Array[Color]) -> void:
		_lit.set_pixelv(pos, cols[0])
		_unlit.set_pixelv(pos, cols[1])
		_normal.set_pixelv(pos, cols[2])
	

	func add(name:String, lit:Image, unlit:Image, normal:Image)->void:
		_img_map[name] = lit
		_img_map[name+"-unlit"] = unlit
		_img_map[name+"-normal"] = normal
	
	func extract(name:String, rect:Rect2i)->void:
		var lit:Image = Image.create_empty(rect.size.x,rect.size.y,false,Image.FORMAT_RGBA8)
		var unlit:Image = Image.create_empty(rect.size.x,rect.size.y,false,Image.FORMAT_RGBA8)
		var normal:Image = Image.create_empty(rect.size.x,rect.size.y,false,Image.FORMAT_RGBA8)
		lit.blend_rect(_lit, rect, Vector2i.ZERO)
		unlit.blend_rect(_unlit, rect, Vector2i.ZERO)
		normal.blend_rect(_normal, rect, Vector2i.ZERO)
		add(name,lit, unlit, normal)
	
	func blend_rect(name:String, src:Rect2i, pos:Vector2i)->void:
		_lit.blend_rect(_img_map[name], src, pos)
		_unlit.blend_rect(_img_map[name+"-unlit"], src, pos)
		_normal.blend_rect(_img_map[name+"-normal"], src, pos)

	func blend(name:String, pos:Vector2i)->void:
		var size: Vector2i = _img_map[name].get_size()
		var rect: Rect2i = Rect2i(Vector2i.ZERO, size)
		_lit.blend_rect(_img_map[name], rect, pos)
		_unlit.blend_rect(_img_map[name+"-unlit"], rect, pos)
		_normal.blend_rect(_img_map[name+"-normal"], rect, pos)
	
	func apply() -> void:
		var new_tex: Texture2D = ImageTexture.create_from_image(_lit)
		var new_tex_unlit: Texture2D = ImageTexture.create_from_image(_unlit)
		var new_tex_normal: Texture2D = ImageTexture.create_from_image(_normal)
		_sprite.texture = new_tex
		_mat.set_shader_parameter("unlit_texture", new_tex_unlit)
		_mat.set_shader_parameter("normalmap", new_tex_normal)
	

var puzzle_1_rect: Rect2i = Rect2i(311, 369, 214, 137)
var corner_size :Vector2i = Vector2i(8,9)

var number_puzzle_funcs: Dictionary[int, Callable] = {
	0: randomize_number_puzzle_0,
	1: randomize_number_puzzle_1,
	2: randomize_number_puzzle_2,
	3: randomize_number_puzzle_3,
	4: randomize_number_puzzle_4,
	
	6: randomize_number_puzzle_6,
	# 7 handled uniquely
	# 8 handled uniquely
}

var puzzle_7_hints:Array[Array] = [
	[3,4,11,12,14,15],
	[1,4,5]
]

func randomize_number_puzzle_7(puzzle: Dictionary[String, Node2D]) -> void:
	var shrine_riddle_numbers: ShrineRiddleNumbers = puzzle["numbers"]
	var left_dots: Sprite2D = puzzle["left"].get_node("RiddleSprite/RiddleDotsHint")
	var mid_dots: Sprite2D = puzzle["mid"].get_node("RiddleDotsHint2")
	var mid_dots_frame: Sprite2D = puzzle["mid"].get_node("RiddleSprite")
	var right_dots: Sprite2D = puzzle["right"].get_node("RiddleDotsHint3")
	var right_dots_frame: Sprite2D = puzzle["mid"].get_node("RiddleSprite")
	
	var solution:Array[int] = []
	
	var number_1:int = 0
	while number_1 == 0:
		number_1 = rng.randi_range(0,9)
	var hint_texture:Texture2D = load("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/adj_hint_%d.png" % number_1)
	left_dots.texture = ImageTexture.create_from_image(hint_texture.get_image())
	left_dots.region_enabled = false
	left_dots.position = Vector2.ZERO
	solution.append(number_1)
	
	var number_2:int = 9
	while number_2 == 9 or number_2 == number_1:
		number_2 = rng.randi_range(0,9)
	hint_texture = load("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/adj_hint_%d.png" % number_2)
	mid_dots.texture = ImageTexture.create_from_image(hint_texture.get_image())
	mid_dots.region_enabled = false
	mid_dots.position = mid_dots_frame.position
	mid_dots.position.x -= 1
	solution.append(number_2)
	
	var number_3:int = 7
	while number_3 == 7 or number_3 == number_1 or number_3 == number_2:
		number_3 = rng.randi_range(0,9)
	hint_texture = load("res://mods-unpacked/MayaXTG-Archipelago/assets/puzzles/adj_hint_%d.png" % number_3)
	var img:Image = hint_texture.get_image()
	img.fill_rect(Rect2i(60, 0, 60, 120), Color.TRANSPARENT)
	img.fill_rect(Rect2i(0, 60, 120, 60), Color.TRANSPARENT)
	right_dots.texture = ImageTexture.create_from_image(img)
	right_dots.region_enabled = false
	right_dots.position = right_dots_frame.position
	right_dots.position.x -= 2
	solution.append(number_3)
		
	shrine_riddle_numbers.correct_value = solution[0] * 100 + solution[1] * 10 + solution[2]
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)

func finalize_number_puzzles(node: Node2D, shrine_riddle_numbers_3: ShrineRiddleNumbers, shrine_riddle_numbers_4: ShrineRiddleNumbers, shrine_riddle_numbers_5: ShrineRiddleNumbers) -> void:
	# Fixes the last puzzle
	var shrine_riddle_numbers: ShrineRiddleNumbers = node.get_node("ShrineRiddleNumbersX4")
	var moon_hints: Array[Node] = node.find_children("MoonHints*")
	var moon_hint_slot_xs: Array[int] = [
		-90,
		-81,
		-72,
		-63,
		
		-18,
		-9,
		0,
		
		55,
		64
	]
	var selected_digit_1: int = -1
	var selected_digits_2: Array[int] = []
	var selected_digit_3: int = -1
	# First block has 1 hint for 4 slots
	var moon_hint: Sprite2D = moon_hints[0]
	var idx:int = rng.randi_range(0,3)
	moon_hint.position.x =  moon_hint_slot_xs[idx]
	selected_digit_1 = idx
	
	# Second block has 2 hints for 3 slots
	var nidx:int = rng.randi_range(0,2)
	var moon_hint_idx:int = 1
	for i:int in range(3):
		if i == nidx:
			continue
		moon_hint = moon_hints[moon_hint_idx]
		moon_hint_idx += 1
		moon_hint.position.x =  moon_hint_slot_xs[4 + i]
		selected_digits_2.append(i)
	
	# Third block has 1 hints for 2 slots
	moon_hint = moon_hints[3]
	idx = rng.randi_range(0,1)
	moon_hint.position.x =  moon_hint_slot_xs[7 + idx]
	selected_digit_3 = idx
	
	var solution:Array[int] = []
	solution.append(int(str(shrine_riddle_numbers_3.correct_value).pad_zeros(4)[selected_digit_1]))
	solution.append(int(str(shrine_riddle_numbers_4.correct_value).pad_zeros(3)[selected_digits_2[0]]))
	solution.append(int(str(shrine_riddle_numbers_4.correct_value).pad_zeros(3)[selected_digits_2[1]]))
	solution.append(int(str(shrine_riddle_numbers_5.correct_value).pad_zeros(2)[selected_digit_3]))
	
	shrine_riddle_numbers.correct_value = solution[0] * 1000 + solution[1] * 100 + solution[2] * 10 + solution[3]
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)

func init_seed()->void:
	rng.seed = hash("%s%s" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	## NOTE: can't call numbers.shuffle() with rng instance so setting global seed instead
	seed(rng.seed)

func randomize_number_puzzle_0(puzzle_sprite: Sprite2D, shrine_riddle_numbers: ShrineRiddleNumbers) -> void:
	var imgs:ImageGroup = ImageGroup.new(puzzle_sprite)
	imgs.extract("top",  Rect2i(385, 164, 43, 8))
	imgs.extract("bottom",  Rect2i(385, 276, 43, 8))
	imgs.extract("l",  Rect2i(385, 248, 8, 8))
	imgs.extract("r",  Rect2i(420, 248, 8, 8))
	imgs.extract("horiz", Rect2i(393,164,27,8))
	imgs.extract("vert", Rect2i(442,172,8,104))
	imgs.extract("zero", Rect2i(442,164,8,120))
	
	var zero_width:int = 8
	var digit_sep:int = 14
	var digit_width:int = 43
	var digit_height:int = 120
	var digit_position: Vector2i = Vector2i(385, 164)
	var solution:Array[int] = [
		rng.randi_range(2,9),
		rng.randi_range(2,9),
		rng.randi_range(2,9),
	]
	solution[rng.randi_range(0,2)] = 0

	imgs.fill_rect(Rect2i(digit_position, Vector2i(digit_width * 2 + zero_width + digit_sep * 2, digit_height)), Color("00000000"))
	
	var cur_x: int = digit_position.x
	var y:int = digit_position.y
	for num:int in solution:
		if num == 0:
			imgs.blend("zero", Vector2i(cur_x, y))
			cur_x += zero_width
		else:
			imgs.blend("top", Vector2i(cur_x, y))
			imgs.blend("bottom", Vector2i(cur_x, y + digit_height - 8))
			imgs.blend("vert", Vector2i(cur_x, y + 8))
			imgs.blend("vert", Vector2i(cur_x + digit_width - 8, y + 8))
			
			var horiz_step: int = (digit_height - 8) / (num - 1)
			for i:int in range(num-1):
				if i > 0:
					imgs.blend("l", Vector2i(cur_x, y + horiz_step * i))
					imgs.blend("horiz", Vector2i(cur_x + 8, y + horiz_step * i))
					imgs.blend("r", Vector2i(cur_x + digit_width - 8, y + horiz_step * i))
			
			cur_x += digit_width
		cur_x += digit_sep
		
	imgs.apply()
	shrine_riddle_numbers.correct_value = solution[0] * 100 + solution[1] * 10 + solution[2]
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)

func randomize_number_puzzle_1(puzzle_sprite: Sprite2D, shrine_riddle_numbers: ShrineRiddleNumbers) -> void:
	var horiz: Image = PUZZLE_1_HORIZ.get_image()
	var vert: Image =  PUZZLE_1_VERT.get_image()
	var corn: Image = PUZZLE_1_CORNERS.get_image()
	var horiz_unlit: Image = PUZZLE_1_HORIZ_UNLIT.get_image()
	var vert_unlit: Image =  PUZZLE_1_VERT_UNLIT.get_image()
	var corn_unlit: Image = PUZZLE_1_CORNERS_UNLIT.get_image()
	var horiz_normal: Image = PUZZLE_1_HORIZ_NORMAL.get_image()
	var vert_normal: Image =  PUZZLE_1_VERT_NORMAL.get_image()
	var corn_normal: Image = PUZZLE_1_CORNERS_NORMAL.get_image()
	var imgs:ImageGroup = ImageGroup.new(puzzle_sprite)
	imgs.add("horiz", horiz, horiz_unlit, horiz_normal)
	imgs.add("vert", vert, vert_unlit, vert_normal)
	imgs.add("corn", corn, corn_unlit, corn_normal)
	
	
	# clear
	imgs.fill_rect(puzzle_1_rect, Color("#00000000"))

	var min_divs:int = 3
	var max_divs:int = puzzle_1_rect.size.x / (corner_size.x) # 25
	
	var n_divs:int = rng.randi_range(min_divs, max_divs)

	var divs: Array[int] = []
	var min_y:int = puzzle_1_rect.position.y
	var max_y:int = puzzle_1_rect.position.y + puzzle_1_rect.size.y - corner_size.y
	var start_y:int = 418
	var end_y:int = 425
	var cur:Vector2i = Vector2i(puzzle_1_rect.position.x, start_y)
	
	var solution:int = 0
	while solution <= 2:
		divs.clear()
		solution = 2
		# plan route
		divs.append(start_y)
		for _i:int in range(n_divs - 2):
			var next_y:int = cur.y
			next_y = rng.randi_range(min_y, max_y)
			if abs(cur.y - next_y) <= corner_size.y*2 or abs(end_y - next_y) <= corner_size.y*2:
				next_y = cur.y
			else:
				solution += 2
			divs.append(next_y)
			cur.y = next_y
		divs.append(end_y)
	
	
	# draw
	cur.y = start_y
	for y:int in divs:
		# draw corner if Δy != 0, else draw line of same length
		var dy:int = y - cur.y
		if dy == 0:
			for _i:int in range(corner_size.x):
				imgs.blend_rect("horiz", Rect2i(0,0,1,corner_size.y), cur)
				cur.x += 1
		else:
			if dy < 0:
				imgs.blend_rect("corn", Rect2i(corner_size.x,corner_size.y,corner_size.x,corner_size.y), cur)
				cur.y -= 1
			elif dy > 0:
				imgs.blend_rect("corn", Rect2i(corner_size.x,0,corner_size.x,corner_size.y), cur)
				cur.y += corner_size.y
			
			var height:int = abs(dy) - corner_size.y
			for _i:int in range(height):
				imgs.blend_rect("vert", Rect2i(0,0,corner_size.x, 1), cur)
				cur.y += sign(dy)

			if dy < 0:
				cur.y -= corner_size.y - 1
				imgs.blend_rect("corn", Rect2i(0,0,corner_size.x,corner_size.y), cur)
				cur.x += corner_size.x
			elif dy > 0:
				imgs.blend_rect("corn", Rect2i(0,corner_size.y,corner_size.x,corner_size.y), cur)
				cur.x += corner_size.x
		# draw division line
		var width:int = puzzle_1_rect.size.x / n_divs - corner_size.x
		
		for i:int in range(width):
			imgs.blend_rect("horiz", Rect2i(0,0,1,corner_size.y), cur)
			cur.x += 1
	
	# Fix gap created by integer division
	var end_x:int = puzzle_1_rect.position.x + puzzle_1_rect.size.x
	while cur.x < end_x:
		imgs.blend_rect("horiz", Rect2i(0,0,1,corner_size.y), cur)
		cur.x += 1
	
	imgs.apply()
	shrine_riddle_numbers.correct_value = solution
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)	
	
func randomize_number_puzzle_2(puzzle_sprite: Sprite2D, shrine_riddle_numbers: ShrineRiddleNumbers) -> void:
	var imgs:ImageGroup = ImageGroup.new(puzzle_sprite)
	var left_rect:Rect2i = Rect2i(263, 12, 150, 141)
	var left_solution:int = 6
	while left_solution == 6:
		left_solution = rng.randi_range(0,9)
	imgs.add("left", PUZZLE_2_LEFT.get_image(), PUZZLE_2_LEFT_UNLIT.get_image(), PUZZLE_2_LEFT_NORMAL.get_image())

	var x:int = 150 * (left_solution / 5)
	var y:int = 142 * (left_solution % 5)
	imgs.blend_rect("left", Rect2i(x,y,150,142), left_rect.position)
	imgs.apply()
	shrine_riddle_numbers.correct_value = left_solution * 100 + (shrine_riddle_numbers.correct_value % 100)
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)
	

func randomize_number_puzzle_3(puzzle_sprite: Sprite2D, shrine_riddle_numbers: ShrineRiddleNumbers) -> void:
	var imgs:ImageGroup = ImageGroup.new(puzzle_sprite)
	imgs.add("box", PUZZLE_3_BOX.get_image(), PUZZLE_3_BOX_UNLIT.get_image(), PUZZLE_3_BOX_NORMAL.get_image())
	var digits:Array[int] = [1,2,3,4,5,6,7,9]
	digits.shuffle()
	imgs.fill_rect(puzzle_sprite.region_rect, Color.TRANSPARENT)
	var solution:Array[int] = []
	for i:int in range(4):
		var num:int = digits.pop_back()
		solution.append(num)
		
		var to_x:int = int(puzzle_sprite.region_rect.position.x)
		var to_y:int = int(puzzle_sprite.region_rect.position.y)
		var from_x:int = 0
		var from_y:int = 0
		if num == 9:
			from_x = 64 * 3
			from_y = 64
		elif num <= 4:
			from_x = (num-1) * 64
			from_y = 0
		else:
			from_x = (num-5) * 64
			from_y = 64
		var to_xs:Array[int] = [0,68,134,200]
		to_x += to_xs[i]

		imgs.blend_rect("box", Rect2i(from_x, from_y, 64, 64), Vector2i(to_x, to_y))

	imgs.apply()
	shrine_riddle_numbers.correct_value = solution[0] * 1000 + solution[1] * 100 + solution[2] * 10  + solution[3]
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)
	
	

func randomize_number_puzzle_4(puzzle_sprite: Sprite2D, shrine_riddle_numbers: ShrineRiddleNumbers) -> void:
	var imgs:ImageGroup = ImageGroup.new(puzzle_sprite)
	var puzzle_pos: Vector2i = Vector2i(11, 103)
	var puzzle_size: Vector2i = Vector2i(204, 116)
	var digit_size:int = 48
	var digit_x_offset:Array[int] = [
		0,
		79,
		79+77
	]
	imgs.add("xor", PUZZLE_4_XORS.get_image(), PUZZLE_4_XORS_UNLIT.get_image(), PUZZLE_4_XORS_NORMAL.get_image())
	imgs.fill_rect(Rect2i(puzzle_pos, puzzle_size), Color.TRANSPARENT)
	var solution:Array[int] = []
	var digits:Array[int] = [0,1,2,3,4,5,6,7,8,9]
	digits.shuffle()
	
	for i:int in range(3):
		var n_1:int = digits.pop_back()
		var n_2:int = digits.pop_back()

		solution.append(n_2)
		var digit_x: int = puzzle_pos.x + digit_x_offset[i]
		imgs.blend_rect("xor", Rect2i(digit_size * n_1, 0, digit_size, digit_size), Vector2i(digit_x, puzzle_pos.y))
		if n_1 < n_2:
			var t:int = n_2
			n_2 = n_1
			n_1 = t
		var x:int = n_1 * digit_size
		var y:int = (n_2+1) * digit_size
		imgs.blend_rect("xor", Rect2i(x, y, digit_size, digit_size), Vector2i(digit_x, puzzle_pos.y + puzzle_size.y - digit_size))
		
	imgs.apply()
	shrine_riddle_numbers.correct_value = solution[0] * 100 + solution[1] * 10 + solution[2]
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)
	
func randomize_number_puzzle_6(puzzle_sprite: Sprite2D, shrine_riddle_numbers: ShrineRiddleNumbers) -> void:
	var imgs:ImageGroup = ImageGroup.new(puzzle_sprite)
	var puzzle_pos:Vector2i = puzzle_sprite.region_rect.position
	imgs.extract("\\", Rect2i(puzzle_pos.x + 103, puzzle_pos.y + 15, 50, 50))
	imgs.extract("/", Rect2i(puzzle_pos.x + 103, puzzle_pos.y + 65, 50, 50))
	
	imgs.extract("-", Rect2i(puzzle_pos.x + 103, puzzle_pos.y + 10, 54, 10))
	imgs.extract("|", Rect2i(puzzle_pos.x + 49, puzzle_pos.y + 10, 9, 55))
	
	var digit_data: Array[int] = [
		0b00000100000000100011,
		0b00000010000010001000,
		0b11000100000000101000,
		0b00000100010000100001,
		0b00010001000001010011,
		0b00100110000100100010,
		0b11010001011001010000,
		0b00001101100001100100,
		0b11100100100100100110,
		0b00100000011001000011
	]
	
	var digits_with_a_horiz_at_top:Array[int] = []
	var digits_with_a_horiz_at_mid:Array[int] = []
	var digits_with_a_horiz_at_bot:Array[int] = []
	for i:int in range(10):
		if (0b11000000000000000000 & digit_data[i]) > 0:
			digits_with_a_horiz_at_top.append(i)
		if (0b00000000011000000000 & digit_data[i]) > 0:
			digits_with_a_horiz_at_mid.append(i)
		if (0b00000000000000000011 & digit_data[i]) > 0:
			digits_with_a_horiz_at_bot.append(i)
	
	var solution_ok:bool = false
	var top:int
	var bot:int
	var mid:int
	var grid:int
	while not solution_ok:
		solution_ok = true
		var tops:Array[int] = digits_with_a_horiz_at_top.slice(0)
		var mids:Array[int] = digits_with_a_horiz_at_mid.slice(0)
		var bots:Array[int] = digits_with_a_horiz_at_bot.slice(0)
		
		top = tops.pick_random()
		mids.erase(top)
		bots.erase(top)
		mid = mids.pick_random()
		bots.erase(mid)
		bot = bots.pick_random()
		
		grid = digit_data[top] | digit_data[mid] | digit_data[bot]
		# validate grid
		for i:int in digits_with_a_horiz_at_top:
			if i == top:
				continue
			var same_hint: bool = (digit_data[i] & 0b11000000000000000000) == (digit_data[top] & 0b11000000000000000000)
			if digit_data[i] & grid == digit_data[i] and same_hint:
				solution_ok = false
				break
		for i:int in digits_with_a_horiz_at_mid:
			if i == mid:
				continue
			var same_hint: bool = (digit_data[i] & 0b00000000011000000000) == (digit_data[mid] & 0b00000000011000000000)
			if digit_data[i] & grid == digit_data[i] and same_hint:
				solution_ok = false
				break
		for i:int in digits_with_a_horiz_at_bot:
			if i == bot:
				continue
			var same_hint: bool = (digit_data[i] & 0b00000000000000000011) == (digit_data[bot] & 0b00000000000000000011)
			if digit_data[i] & grid == digit_data[i] and same_hint:
				solution_ok = false
				break
		if top == 2 and mid == 3 and bot == 5:
			# get this vanilla shit outta here
			solution_ok = false
	
	# Generate the moon hints
	var parent: Node2D = puzzle_sprite.get_parent()
	var vanilla_moon_hints: Array[Node] = parent.find_children("MoonHints*")
	var example: Sprite2D = vanilla_moon_hints[0]
	var x_pos: Array[int] = [
		vanilla_moon_hints[1].position.x,
		vanilla_moon_hints[2].position.x,
		vanilla_moon_hints[0].position.x
	]
	
	var matrix: Array[Array] = []
	matrix.append([0,0,0])
	matrix.append([0,0,0])
	matrix.append([0,0,0])
	
	var d_digits:Array[int] = [top, mid, bot]
	var d_offsets:Array[int] = [19, 10, 1]
	for i:int in range(len(d_digits)):
		var d_digit:int = d_digits[i]
		var mask:int = 0b1 << d_offsets[i]
		if digit_data[d_digit] & mask == mask:
			matrix[0][i] = 1
		mask |= (mask >> 1)
		if digit_data[d_digit] & mask == mask:
			matrix[1][i] = 1
		mask &= (mask >> 1)
		if digit_data[d_digit] & mask == mask:
			matrix[2][i] = 1
		
	for i:int in range(3):
		for j:int in range(3):
			if matrix[j][i] == 0:
				continue
			var copy:Sprite2D = example.duplicate()
			copy.position.x = x_pos[j]
			copy.position.y = vanilla_moon_hints[0].position.y + 50 * i
			parent.add_child(copy)

	for node:Node in vanilla_moon_hints.slice(0, 5):
		node.queue_free()

	var puzzle_start: Vector2i = Vector2i(puzzle_pos.x + 49, puzzle_pos.y + 10)
	var puzzle_size: Vector2i = Vector2i(108, 110)
	imgs.fill_rect(Rect2i(puzzle_start, puzzle_size), Color.TRANSPARENT)
	
	# Let's number each vertex now, from 0 to 8
	# 0-1-2
	# |X|X| 
	# 3-4-5
	# |X|X| 
	# 6-7-8
	
	# all possible edges, in the same order as the bits used above
	var edges:Array[Vector2i] = [
		Vector2i(0,1),Vector2i(1,2),
		Vector2i(0,3),
		Vector2i(0,4),Vector2i(1,3),
		Vector2i(1,4),
		Vector2i(1,5),Vector2i(2,4),
		Vector2i(2,5),
		Vector2i(3,4), Vector2i(4,5),
		Vector2i(3,6), 
		Vector2i(3,7), Vector2i(4,6),
		Vector2i(4,7),
		Vector2i(4,8), Vector2i(5,7),
		Vector2i(5,8),
		Vector2i(6,7), Vector2i(7,8)
	]

	# I dunno about creating sprites, so let's generate it from scratch
	var color_groove: Array[Color] = [Color('421e21'), Color('2c1416'), Color('8080f9')]
	var color_rim: Array[Color] = [Color('57282b'), Color('3a1b1d'), Color('8080f9')]
	var color_shadow: Array[Color] = [Color('000000'), Color('000000'), Color('808000')]
	var color_light: Array[Color] = [Color('79373d'), Color('512529'), Color('80b3f9')]

	for n:int in range(20):
		var mask:int = 0b1 << 19
		mask = mask >> n
		if grid & mask > 0:
			var edge: Vector2i = edges[n]
			var from_point: Vector2i = Vector2i(
				edge.x % 3,
				edge.x / 3,
			)
			var to_point: Vector2i = Vector2i(
				edge.y % 3,
				edge.y / 3,
			)
			# now to trace a line (in all three images) between these two points
			# 10 px high if horiz
			# 8 px wide if vert
			# 15 px high if diag
			
			var quarter_size:int = 50
			# Convert to image points
			from_point = puzzle_start + from_point * quarter_size
			to_point = puzzle_start + to_point * quarter_size
			
			
			if from_point.y != to_point.y and from_point.x != to_point.x:
				# diag
				var qx: int = min(from_point.x, to_point.x)
				var quarter_pos: Vector2i = Vector2i(qx,from_point.y)
				var going_up: bool = qx == to_point.x # because destination x was smaller
				
				var full_quarter: Rect2i = Rect2i(quarter_pos, Vector2i(quarter_size + 8 ,quarter_size + 10))
				var quarter_with_missing_height: Rect2i = Rect2i(quarter_pos + Vector2i(0, 1), full_quarter.size - Vector2i(0, 2))
				var quarter_with_missing_width: Rect2i = Rect2i(quarter_pos + Vector2i(1, 0), full_quarter.size - Vector2i(2, 0))

				for x:int in range(quarter_size + 8):
					var px: int = qx + x
					var py: int = from_point.y + ((quarter_size + 10 - 15)  - x if going_up else x)
					py += 6 if going_up else - 6 # centre it
					var diag_line: Rect2i = Rect2i(Vector2i(px, py), Vector2i(1,15))

					imgs.fill_rects(diag_line.intersection(quarter_with_missing_height), color_groove)
					imgs.fill_rects(diag_line.intersection(quarter_with_missing_width), color_groove)
				
			elif from_point.y == to_point.y:
				# horiz
				var rect: Rect2i = Rect2i(from_point, Vector2i(quarter_size + 8, 10))
				var rect_with_missing_height: Rect2i = Rect2i(from_point + Vector2i(0, 1), rect.size - Vector2i(0,2))
				var rect_with_missing_width: Rect2i = Rect2i(from_point + Vector2i(1, 0), rect.size - Vector2i(2,0))
				imgs.fill_rects(rect.intersection(rect_with_missing_height), color_groove)
				imgs.fill_rects(rect.intersection(rect_with_missing_width), color_groove)
			else:
				#vert
				var rect: Rect2i = Rect2i(from_point, Vector2i(8, quarter_size + 10))
				var rect_with_missing_height: Rect2i = Rect2i(from_point + Vector2i(0, 1), rect.size - Vector2i(0,2))
				var rect_with_missing_width: Rect2i = Rect2i(from_point + Vector2i(1, 0), rect.size - Vector2i(2,0))
				imgs.fill_rects(rect.intersection(rect_with_missing_height), color_groove)
				imgs.fill_rects(rect.intersection(rect_with_missing_width), color_groove)
	
	# Time for some shading omggg
	var img_edges: Dictionary[Vector2i, Color] = {}
	
	for px:int in range(puzzle_size.x):
		for py:int in range(puzzle_size.y):
			var x:int = px + puzzle_start.x
			var y:int = py + puzzle_start.y
			var c: Color = imgs._lit.get_pixel(x, y)
			if c.a > 0:
				# is this nontransparent pixel an edge?
				var neighs: Array[Vector2i] = get_neighbours(imgs._lit, x, y)
				if neighs.reduce(func(accum:bool, pos:Vector2i) -> bool:
					if accum:
						return true
					return imgs._lit.get_pixelv(pos).a == 0
				, false):
					img_edges[Vector2i(x,y)] = c
	var img_rims: Dictionary[Vector2i, Color] = {}
	for pixel:Vector2i in img_edges:
		var neighs: Array[Vector2i] = get_neighbours(imgs._lit, pixel.x, pixel.y, dirs_8)
		for n:Vector2i in neighs:
			var col:Color = imgs._lit.get_pixelv(n)
			if n not in img_edges and col.a > 0:
				img_rims[n] = col
				imgs.set_pixels(n, color_rim)
	for pixel:Vector2i in img_rims:
		var above:Vector2i = pixel + Vector2i(0, -1)
		var below:Vector2i = pixel + Vector2i(0, 1)
		
		if above not in img_rims and above not in img_edges:
			imgs.set_pixels(above, color_light)
		if below not in img_rims and below not in img_edges:
			imgs.set_pixels(below, color_shadow)
	
		

	imgs.apply()
	shrine_riddle_numbers.correct_value = bot * 100 + top * 10 + mid
	ModLoaderLog.debug("solution for number puzzle %d is %d" % [shrine_riddle_numbers.id, shrine_riddle_numbers.correct_value], ArchipelagoMod.LOG_NAME)



var dirs: Array[Vector2i] = [Vector2i(0,1), Vector2i(0,-1), Vector2i(-1,0), Vector2i(1,0)]
var dirs_8: Array[Vector2i] = [Vector2i(0,1), Vector2i(0,-1), Vector2i(-1,0), Vector2i(1,0),Vector2i(1,1), Vector2i(1,-1), Vector2i(-1,1), Vector2i(-1,-1)]
func get_neighbours(img:Image, x:int, y:int, adjacency: Array[Vector2i] = dirs) -> Array[Vector2i]:
	var cols: Array[Vector2i] = []
	for dir:Vector2i in adjacency:
		var nx:int = x + dir.x
		var ny:int = y + dir.y
		if nx >= 0 and ny >= 0 and nx < img.get_width() and ny < img.get_height():
			cols.append(Vector2i(nx, ny))
		
	return cols
	
	
