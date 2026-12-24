class_name PaletteRandomizer
extends Node

const PLAYER_ANIMS: Texture2D = preload("res://gg/textures/game/player/player-animations.png")
const PLAYER_BODY: Texture2D = preload("res://gg/textures/game/player/body.png")
const PLAYER_FACE: Texture2D = preload("res://gg/textures/game/player/face.png")
const PLAYER_SHTIL: Texture2D = preload("res://gg/textures/game/player/shtil.png")
const PLAYER_FOOT: Texture2D = preload("res://gg/textures/game/player/foot.png")

const BLUES: Array[Color] = [
	Color('1953bf'),
	Color('3c83f3'),
	Color('289ddc'),
	Color('86defd')
]

const REDS: Array[Color] = [
	Color('971b1b'),
	Color('c11c1c')
]

const BROWNS: Array[Color] = [
	Color('463d2e'),
	Color('615849')
]

var rng: RandomNumberGenerator
func _ready() -> void:
	rng = RandomNumberGenerator.new()

func _shift_hsl(texture: Texture2D)->void:
	## TODO: somehow get ORIGINAL image in case player is switching between two seeds
	var img: Image = texture.get_image()
	var blue_hue: float = BLUES[1].ok_hsl_h
	var red_hue: float = REDS[1].ok_hsl_h
	var brown_hue: float = BROWNS[1].ok_hsl_h

	for x:int in img.get_size().x:
		for y:int in img.get_size().y:
			var col: Color = img.get_pixel(x, y)
			var idx:int = BLUES.find(col)
			if idx > -1:
				col.ok_hsl_h = fmod(blue_hue + _hair_shift, 1)
				col.ok_hsl_s = max(0, min(1, col.ok_hsl_s + _blue_sl_shift))
				col.ok_hsl_l = max(0, min(1, col.ok_hsl_l + _blue_sl_shift))
				img.set_pixel(x, y, col)
				continue
			idx = REDS.find(col)
			if idx > -1:
				col.ok_hsl_h = fmod(red_hue + _coat_shift, 1)
				col.ok_hsl_s = max(0, min(1, col.ok_hsl_s + _red_sl_shift))
				col.ok_hsl_l = max(0, min(1, col.ok_hsl_l + _red_sl_shift))
				img.set_pixel(x, y, col)
				continue
			idx = BROWNS.find(col)
			if idx > -1:
				col.ok_hsl_h = fmod(brown_hue + _shoe_shift, 1)
				col.ok_hsl_s = max(0, min(1, col.ok_hsl_s + _brown_sl_shift))
				col.ok_hsl_l = max(0, min(1, col.ok_hsl_l + _brown_sl_shift))
				img.set_pixel(x, y, col)
				continue
	RenderingServer.texture_2d_update(texture.get_rid(), img, 0)

var _hair_shift:float
var _coat_shift:float
var _shoe_shift:float
var _blue_sl_shift:float
var _red_sl_shift:float
var _brown_sl_shift:float

func apply()->void:
	rng.seed = hash("%s%s_palette" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	
	_hair_shift = rng.randf_range(0,1)
	_coat_shift = rng.randf_range(0,1)
	_shoe_shift = rng.randf_range(0,1)
	var max_sl_diff:float = 0.25
	_blue_sl_shift = rng.randf_range(-max_sl_diff/2, max_sl_diff)
	_red_sl_shift = rng.randf_range(-max_sl_diff/2, max_sl_diff)
	_brown_sl_shift = rng.randf_range(-max_sl_diff/2, max_sl_diff)
	
	_shift_hsl(PLAYER_ANIMS)
	_shift_hsl(PLAYER_FACE)
	_shift_hsl(PLAYER_SHTIL)
	_shift_hsl(PLAYER_BODY)
	_shift_hsl(PLAYER_FOOT)
