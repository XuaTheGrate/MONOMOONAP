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

func _shift_hue(texture: Texture2D, hair_shift:float, coat_shift:float, shoe_shift:float)->void:
	var img: Image = texture.get_image()
	var blue_hue: float = BLUES[1].ok_hsl_h
	var red_hue: float = REDS[1].ok_hsl_h
	var brown_hue: float = BROWNS[1].ok_hsl_h
	
	for x:int in img.get_size().x:
		for y:int in img.get_size().y:
			var col: Color = img.get_pixel(x, y)
			var idx:int = BLUES.find(col)
			if idx > -1:
				col.ok_hsl_h = fmod(blue_hue + hair_shift, 1)
				img.set_pixel(x, y, col)
				continue
			idx = REDS.find(col)
			if idx > -1:
				col.ok_hsl_h = fmod(red_hue + coat_shift, 1)
				img.set_pixel(x, y, col)
				continue
			idx = BROWNS.find(col)
			if idx > -1:
				col.ok_hsl_h = fmod(brown_hue + shoe_shift, 1)
				img.set_pixel(x, y, col)
				continue
	RenderingServer.texture_2d_update(texture.get_rid(), img, 0)

func apply()->void:
	rng.seed = hash("%s%s_palette" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	
	var hair_shift:float = rng.randf_range(0,1)
	var coat_shift:float = rng.randf_range(0,1)
	var shoe_shift:float = rng.randf_range(0,1)
	
	ModLoaderLog.debug("hair: %f coat: %f" % [hair_shift,coat_shift], ArchipelagoMod.LOG_NAME)
	
	_shift_hue(PLAYER_ANIMS, hair_shift, coat_shift, shoe_shift)
	_shift_hue(PLAYER_FACE, hair_shift, coat_shift, shoe_shift)
	_shift_hue(PLAYER_SHTIL, hair_shift, coat_shift, shoe_shift)
	_shift_hue(PLAYER_BODY, hair_shift, coat_shift, shoe_shift)
	_shift_hue(PLAYER_FOOT, hair_shift, coat_shift, shoe_shift)
