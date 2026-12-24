class_name CollectableAP
extends Collectable

const ITEM_AP: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/collectible_ap.tscn")
const ITEM_MAP: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_map.tscn")
const ITEM_CONCH: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_conch.tscn")
const ITEM_LYRE: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_instrument.tscn")
const ITEM_MARKERS: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_markers.tscn")
const ITEM_PAGE: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_page.tscn")
const ITEM_ORB: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_orb.tscn")
const ITEM_RELIC: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_trophy.tscn")
const ITEM_GOLDEN_QUILL: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectable_golden_quill.tscn")
const ITEM_FRAGMENT: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectible_moon_fragment.tscn")
const ITEM_EMBLEM: PackedScene = preload("res://mods-unpacked/MayaXTG-Archipelago/scenes/ap_collectables/ap_collectible_emblem.tscn")

var location_id: int
var item_id: int

var room_index:Vector2i = Vector2i(-1, -1)
var is_in_darkness:bool = false

# uncomment sprites when we add them as actual collectables
var trap_sprites: Array[String] = [
	#"acorntrap",
	#"geartrap",
	#"hammertrap",
	#"pulleytrap",
	"rolltrap",
	"skulltrap",
	#"springtrap",
	#"sunstonetrap,
	"mapsoul-trap",
	#"mechsoul-trap",
	#"iceblocksoul-trap",
	"wallbreaktrap"
]
var unlits: Dictionary = {
	"rolltrap": "rollball%s.png",
	"skulltrap": "playersoul%s.png",
	"mapsoul-trap": "mapsoul%s.png",
	"wallbreaktrap": "armadilloball%s.png"
}
var trap_sprite_path: String = "res://mods-unpacked/MayaXTG-Archipelago/assets/trap_sprites/monomoon-%s.png"

var progression_sprites: Array[String] = [
	"braziersoul%s.png",
	"collectible-ap%s.png", # only one not in items/
	"dragonegg1%s.png",
	#"gearsoul%s.png",
	"mapsoul%s.png",
	#"mechsoul%s.png",
	#"moonblocksoul%s.png",
	"playersoul%s.png",
	#"progressive_acorn%s.png",
	#"pulleysoul%s.png",
	"rollball%s.png",
	"armadilloball%s.png",
	"sleepability%s.png",
	"star-emblem%s.tres",
	"water-emblem%s.tres",
	"earth-emblem%s.tres",
	"crown-emblem%s.tres",
	"framesoul%s.png",
	"dizzyclock%s.png"
]
var progression_sprite_path: String = "res://mods-unpacked/MayaXTG-Archipelago/assets/items/%s"

@onready var progresion_item_particles: GPUParticles2D = get_node_or_null("%ProgressionItemParticles")

static func create_new(location: int, item_id: int) -> CollectableAP:
	var s: CollectableAP
	
	match item_id:
		-1: s = ITEM_AP.instantiate()
		1000: s = ITEM_MAP.instantiate()
		1001: s = ITEM_CONCH.instantiate()
		1002: s = ITEM_LYRE.instantiate()
		1003: s = ITEM_MARKERS.instantiate()
		8000: 
			s = ITEM_AP.instantiate()
			s.setup_egg_crack()
		_:
			match item_id / 1000:
				2: s = ITEM_PAGE.instantiate()
				3:
					s = ITEM_ORB.instantiate()
					s.setup_orb(item_id)
				4: s = ITEM_GOLDEN_QUILL.instantiate()
				5:
					s = ITEM_RELIC.instantiate()
					s.setup_relic(item_id)
				6:
					s = ITEM_FRAGMENT.instantiate()
					s.setup_fragment()
				7:
					s = ITEM_EMBLEM.instantiate()
					s.setup_emblem(item_id)
				13:
					s = ITEM_AP.instantiate()
					s.setup_trap()
				_:
					s = ITEM_AP.instantiate()
					var item_name: String = ArchipelagoMod.instance.manager.item_id_to_name_by_game["MONOMOON"][item_id]
					if item_name in ArchipelagoManager.ITEM_ASSETS:
						s.setup_generic(item_name)
					else:
						ModLoaderLog.warning("Unsupported item ID %d" % item_id, ArchipelagoMod.LOG_NAME)
	
	s.location_id = location
	s.item_id = item_id
	return s

func trap_randomize_sprite() -> void:
	var apsprite: Sprite2D = $Squasher/Sprite
	var rand: String = trap_sprites.pick_random()
	apsprite.texture = load(trap_sprite_path % rand)
	apsprite.material.set_shader_parameter("unlit_texture", load(progression_sprite_path % (unlits[rand] % "-unlit")))
	apsprite.material.set_shader_parameter("normalmap", load(progression_sprite_path % (unlits[rand] % "-normal")))
	$Squasher/Sprite/SelectedOutline.texture = apsprite.texture
	icon = apsprite.texture
	ModLoaderLog.debug("Instantiated trap sprite with texture '%s'" % rand, ArchipelagoMod.LOG_NAME)

func set_trap_sprite() -> void:
	var item: String = progression_sprites.pick_random()
	var path: String = ""
	# Handle special case
	if item == "collectible-ap%s.png":
		path = "res://mods-unpacked/MayaXTG-Archipelago/assets/%s"
	else:
		path = progression_sprite_path
	
	$Squasher/Sprite.texture = load(path % (item % ""))
	$Squasher/Sprite.material.set_shader_parameter("unlit_texture", load(path % (item % "-unlit")))
	$Squasher/Sprite.material.set_shader_parameter("normalmap", load(path % (item % "-normal")))
	$Squasher/Sprite/SelectedOutline.texture = $Squasher/Sprite.texture
	icon = $Squasher/Sprite.texture
	ModLoaderLog.debug("Hidden trap as %s" % item, ArchipelagoMod.LOG_NAME)

func trap_flip_sprite_x() -> void:
	set_trap_sprite()
	scale.x = -1
	ModLoaderLog.debug("Trap sprite has been flipped on the X axis", ArchipelagoMod.LOG_NAME)

func trap_particles() -> void:
	set_trap_sprite()
	%TrapItemParticles.visible = true
	ModLoaderLog.debug("Trap has particles enabled", ArchipelagoMod.LOG_NAME)

func setup_trap() -> void:
	if not ArchipelagoMod.instance.manager.slot_data.get("disguise_traps", false):
		return
	var i: int = randi_range(1, 3)
	if i == 1:
		trap_randomize_sprite()
	elif i == 2:
		trap_flip_sprite_x()
	elif i == 3:
		trap_particles()

func setup_orb(item_id: int) -> void:
	match item_id / 100:
		30: $Squasher/Sprite.frame = 0
		31: $Squasher/Sprite.frame = 2
		32: $Squasher/Sprite.frame = 3
		33: $Squasher/Sprite.frame = 1
		_: ModLoaderLog.error("Failed to handle orb item id %d" % item_id, ArchipelagoMod.LOG_NAME)

func setup_relic(item_id: int) -> void:
	match item_id:
		5000:
			$Squasher/Sprite.frame = 1
			$Squasher/Sprite/SelectedOutline.frame = 1
		5001:
			$Squasher/Sprite.frame = 5
			$Squasher/Sprite/SelectedOutline.frame = 5
		5002:
			$Squasher/Sprite.frame = 4
			$Squasher/Sprite/SelectedOutline.frame = 4
		5003:
			$Squasher/Sprite.frame = 3
			$Squasher/Sprite/SelectedOutline.frame = 3
		5004:
			$Squasher/Sprite.frame = 6
			$Squasher/Sprite/SelectedOutline.frame = 6
		5005:
			$Squasher/Sprite.frame = 7
			$Squasher/Sprite/SelectedOutline.frame = 7
		5006:
			$Squasher/Sprite.frame = 2
			$Squasher/Sprite/SelectedOutline.frame = 2
		5007:
			$Squasher/Sprite.frame = 0
			$Squasher/Sprite/SelectedOutline.frame = 0

func _on_ap_item_received(item: APWSClasses.NetworkItem) -> void:
	if item_id != item.item:
		return

	if item.item / 1000 == 6:
		var t: Collectable.Type = ArchipelagoManager.get_next_fragment()
		var texture: Texture2D = CollectableMoonFragment.sprites[t]
		icon = texture
		$Squasher/Sprite.texture = texture
		$Squasher/Sprite/SelectedOutline.texture = texture
	elif item.item == 8000:
		var idx:int = min(2, ArchipelagoManager.get_next_egg_crack())
		var texture: Texture2D = ArchipelagoManager.EGG_CRACK_SPRITES[idx]
		
		icon = texture
		$Squasher/Sprite.texture = texture
		$Squasher/Sprite/SelectedOutline.texture = texture
		$Squasher/Sprite.material.set_shader_parameter("unlit_texture", ArchipelagoManager.EGG_CRACK_UNLIT[idx])
		$Squasher/Sprite.material.set_shader_parameter("normalmap", ArchipelagoManager.EGG_CRACK_NORMAL[idx])

func setup_fragment() -> void:
	ArchipelagoMod.instance.ap_item_received.connect(_on_ap_item_received)
	var t: Collectable.Type = ArchipelagoManager.get_next_fragment()
	var texture: Texture2D = CollectableMoonFragment.sprites[t]
	icon = texture
	$Squasher/Sprite.texture = texture
	$Squasher/Sprite/SelectedOutline.texture = texture

func setup_egg_crack() -> void:
	ArchipelagoMod.instance.ap_item_received.connect(_on_ap_item_received)
	var idx:int = min(2, ArchipelagoManager.get_next_egg_crack())
	var texture: Texture2D = ArchipelagoManager.EGG_CRACK_SPRITES[idx]
	
	icon = texture
	$Squasher/Sprite.texture = texture
	$Squasher/Sprite/SelectedOutline.texture = texture
	$Squasher/Sprite.material.set_shader_parameter("unlit_texture", ArchipelagoManager.EGG_CRACK_UNLIT[idx])
	$Squasher/Sprite.material.set_shader_parameter("normalmap", ArchipelagoManager.EGG_CRACK_NORMAL[idx])

func setup_emblem(item_id: int) -> void:
	var sprites: Array[Texture2D]
	match item_id:
		7000: sprites = CollectableEmblem.get_sprites(CollectableEmblem.EmblemType.Earth)
		7001: sprites = CollectableEmblem.get_sprites(CollectableEmblem.EmblemType.Water)
		7002: sprites = CollectableEmblem.get_sprites(CollectableEmblem.EmblemType.Star)
		7003: sprites = CollectableEmblem.get_sprites(CollectableEmblem.EmblemType.Crown)
	icon = sprites[0]
	$Squasher/Sprite.texture = icon
	$Squasher/Sprite/SelectedOutline.texture = icon
	$Squasher/Sprite.material.set_shader_parameter("unlit_texture", sprites[1])
	$Squasher/Sprite.material.set_shader_parameter("normalmap", sprites[2])


func setup_generic(item_name: String) -> void:
	var base: String = ArchipelagoManager.ITEM_ASSET_DIR + ArchipelagoManager.ITEM_ASSETS[item_name]
	if ResourceLoader.exists(base + ".png"):
		icon = load(base + ".png")
		$Squasher/Sprite.texture = icon
		$Squasher/Sprite/SelectedOutline.texture = icon
		if ResourceLoader.exists(base + "-unlit.png"):
			$Squasher/Sprite.material.set_shader_parameter("unlit_texture", load(base + "-unlit.png"))
		if ResourceLoader.exists(base + "-normal.png"):
			$Squasher/Sprite.material.set_shader_parameter("normalmap", load(base + "-normal.png"))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	type = ArchipelagoMod.AP_COLLECTABLE_TYPE
	await super()
	room_index = GameGlobals.get_room_index(global_position)
	if GameGlobals.map:
		if not GameGlobals.map.is_ready_to_paint:
			await GameGlobals.map.ready_to_paint
		GameGlobals.map.paint_ap(self)
	if progresion_item_particles:
		var scout: APWSClasses.NetworkItem = ArchipelagoMod.instance.manager.scouts.get(location_id)
		if scout and scout.flags & 0b0001 == 0b0001:
			progresion_item_particles.visible = true
		

func set_collected() -> void:
	super()
	ModLoaderLog.info("set_collected AP item %d" % location_id, ArchipelagoMod.LOG_NAME)


func on_collected()->void:
	await super()
	ArchipelagoMod.instance.manager.try_show_popup_for_location(location_id)

func spawn_collected_effect() -> Node2D:
	var effect: Node2D = super ()
	if effect is APCollectedEffect:
		(effect as APCollectedEffect).set_icon(sprite.texture, sprite.frame, sprite.hframes, sprite.vframes)
	if effect is OrbCollectedEffect:
		(effect as OrbCollectedEffect).set_orb_color(sprite.frame)
	return effect
