class_name PaletteRandomizer
extends Node

const PLAYER_TEXTURES: Array[Texture2D] = [
	preload("res://gg/textures/game/player/player-animations.png"),
	preload("res://gg/textures/game/player/body.png"),
	preload("res://gg/textures/game/player/face.png"),
	preload("res://gg/textures/game/player/foot.png"),
	preload("res://gg/textures/game/player/shtil.png"),
]

var rng: RandomNumberGenerator
func _ready() -> void:
	rng = RandomNumberGenerator.new()

func apply()->void:
	rng.seed = hash("%s%s_palette" % [ArchipelagoManager.instance.get_seed(), ArchipelagoMod.instance.player_id])
	
	var hue_shift:float = rng.randf_range(0,1)
	for texture:Texture2D in PLAYER_TEXTURES:
		var img: Image = texture.get_image()
		for x:int in img.get_size().x:
			for y:int in img.get_size().y:
				var col: Color = img.get_pixel(x, y)
				var next:float = col.h + hue_shift
				while next > 1:
					next -= 1
				col.h = next
				img.set_pixel(x,y,col)
		RenderingServer.texture_2d_update(texture.get_rid(), img, 0)
