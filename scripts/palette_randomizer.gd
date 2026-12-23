class_name PaletteRandomizer
extends Node

const PLAYER_ANIMS: Texture2D = preload("res://gg/textures/game/player/player-animations.png")
const PLAYER_ANIMS_MASK_COAT: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/palette/player-animations-mask-coat.png")
const PLAYER_ANIMS_MASK_HAIR: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/palette/player-animations-mask-hair.png")
const PLAYER_BODY: Texture2D = preload("res://gg/textures/game/player/body.png")
const PLAYER_FACE: Texture2D = preload("res://gg/textures/game/player/face.png")
const PLAYER_FACE_MASK: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/palette/face-mask.png")
const PLAYER_SHTIL: Texture2D = preload("res://gg/textures/game/player/shtil.png")
	

var rng: RandomNumberGenerator
func _ready() -> void:
	rng = RandomNumberGenerator.new()

func _shift_hue(texture: Texture2D, shift:float) -> void:
	var img: Image = texture.get_image()
	for x:int in img.get_size().x:
		for y:int in img.get_size().y:
			var col: Color = img.get_pixel(x, y)
			var next:float = col.ok_hsl_h + shift
			while next > 1:
				next -= 1
			col.ok_hsl_h = next
			img.set_pixel(x,y,col)
	RenderingServer.texture_2d_update(texture.get_rid(), img, 0)
	
func _shift_hue_masked(texture: Texture2D, mask: Texture2D, shift:float) -> void:
	var img: Image = texture.get_image()
	_shift_hue(mask, shift)
	var img_mask: Image = mask.get_image()
	img.blend_rect(img_mask, Rect2i(Vector2i.ZERO, img_mask.get_size()), Vector2i.ZERO)
	RenderingServer.texture_2d_update(texture.get_rid(), img, 0)

func apply()->void:
	rng.seed = hash("%s%s_palette" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	
	var hair_shift:float = rng.randf_range(0,1)
	var coat_shift:float = rng.randf_range(0,1)
	
	ModLoaderLog.debug("hair: %f coat: %f" % [hair_shift,coat_shift], ArchipelagoMod.LOG_NAME)
	
	_shift_hue_masked(PLAYER_ANIMS, PLAYER_ANIMS_MASK_COAT, coat_shift)
	_shift_hue_masked(PLAYER_ANIMS, PLAYER_ANIMS_MASK_HAIR, hair_shift)
	_shift_hue_masked(PLAYER_FACE, PLAYER_FACE_MASK, hair_shift)
	_shift_hue(PLAYER_BODY, coat_shift)
	_shift_hue(PLAYER_SHTIL, hair_shift)
