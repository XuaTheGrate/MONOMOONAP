class_name ArchipelagoManager
extends Node

#region Ancient sprite overrides
const MOON_FRAGMENT_1: Texture2D = preload("res://gg/textures/game/constellation/ancients/moon-fragment-1.png")
const MOON_FRAGMENT_2: Texture2D = preload("res://gg/textures/game/constellation/ancients/moon-fragment-2.png")
const MOON_FRAGMENT_3: Texture2D = preload("res://gg/textures/game/constellation/ancients/moon-fragment-3.png")
const MOON_FRAGMENT_4: Texture2D = preload("res://gg/textures/game/constellation/ancients/moon-fragment-4.png")
const CANDLE_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/items/candle.png")
const CONCH_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/items/conch.tres")
const LYRE_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/items/instrument.tres")
const MARKERS_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/items/map-markers.png")
const MAP_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/items/map.tres")
const GQUILL_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/golden-quill.png")
const PAGE_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/quill.png")
const AMULET_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_amulet.tres")
const CROWN_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_crown.tres")
const FRUIT_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_fruit.tres")
const HOURGLASS_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_hourglass.tres")
const MIRROR_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_mirror.tres")
const SCALES_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_scales.tres")
const SKULL_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_skull.tres")
const WAND_SPRITE: Texture2D = preload("res://gg/textures/game/collectables/secret-collectables/relic_wand.tres")
const BLUE_ORB_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/blue_orb.tres")
const GREEN_ORB_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/green_orb.tres")
const RED_ORB_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/red_orb.tres")
const YELLOW_ORB_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/yellow_orb.tres")
const EARTH_EMBLEM_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/earth-emblem.tres")
const STAR_EMBLEM_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/star-emblem.tres")
const WATER_EMBLEM_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/water-emblem.tres")
const CROWN_EMBLEM_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/crown-emblem.tres")
const BRAZIERS_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/braziersoul.png")
const EGG_CRACK_SPRITES: Array[Texture2D] = [preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg1.png"), preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg2.png"), preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg3.png")]
const AP_SPRITE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/collectible-ap.png")
#endregion

const EGG_CRACK_UNLIT: Array[Texture2D] = [preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg1-unlit.png"), preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg2-unlit.png"), preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg3-unlit.png")]
const EGG_CRACK_NORMAL: Array[Texture2D] = [preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg1-normal.png"), preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg2-normal.png"), preload("res://mods-unpacked/MayaXTG-Archipelago/assets/items/dragonegg3-normal.png")]

const FONT_MONOGRAM: Font = preload("res://gg/fonts/monogram-extended.ttf")
const FONT_MOONSCRIPT: Font = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/fonts/moonscript_with_digits_and_extra_height.ttf")

const MAX_ORB_COUNT:int = 7
const COLOUR_PROGRESSION:Color = Color('AF99EF')
const COLOUR_USEFUL:Color = Color('6D8BE8')
const COLOUR_TRAP:Color = Color('FA8072')
const COLOUR_FILLER:Color = Color('00EEEE')

const PAGE_TYPE: Dictionary[int, BookPage.Type] = {
	2000: BookPage.Type.RUINS_EMBLEMS,
	2001: BookPage.Type.MERGE_MONOMOON, # assumption
	2002: BookPage.Type.CANVAS_USAGE,
	2003: BookPage.Type.CONSTELLATIONS, # assumption
	2004: BookPage.Type.CASTLE_INTERIOR,
	2005: BookPage.Type.CASTLE_POWER_MECHANISM,
	2006: BookPage.Type.SKY_DRAGON_MAGIC_GRID,
	2007: BookPage.Type.CONSTELLATION_OWL,
	2008: BookPage.Type.DEN_CREATURES,
	2009: BookPage.Type.MAGIC_GRID,
	2010: BookPage.Type.EARTH_DRAGON_MAGIC_GRID,
	2011: BookPage.Type.CHEST_RITUAL_BED,
	2012: BookPage.Type.SLIDE, # NOTICE: we could tie the sliding mechanic to this item specifically
	2013: BookPage.Type.THRONE,
	2014: BookPage.Type.CANVAS_REGIONS,
	2015: BookPage.Type.WATERWORKS_WATER_WHEEL,
	2016: BookPage.Type.WATERWORKS_MAP,
	2017: BookPage.Type.CHECKPOINT_MECHANISM,
	2018: BookPage.Type.ENGINEERS_TOWER,
	2019: BookPage.Type.SWAMP_CREATURES,
	2020: BookPage.Type.WATER_DRAGON_MAGIC_GRID,
	2021: BookPage.Type.WATER_DRAGON_PUZZLE_HINT,
	2022: BookPage.Type.SKY_DRAGON_PUZZLE_HINT,
	2023: BookPage.Type.CHEST_DOOR, # assumption
	2024: BookPage.Type.CHEST_REPEL_STONE,
	2025: BookPage.Type.CHEST_DIAMONDS_WALL,
	2026: BookPage.Type.ENDING,
	2027: BookPage.Type.RELICS,
	2028: BookPage.Type.EARTH_DRAGON_PUZZLE_HINT
}

const ABILITIES: Dictionary[int,String] = {
	12000: 'Ability: Dizzy',
	12001: 'Ability: Sleep',
	12002: 'Ability: Roll',
	12003: 'Ability: Progressive Roll',
	12005: 'Ability: Self Infusion',
	12006: 'Ability: Frame Locking',
	12007: 'Ability: Extended Bounds'
}

const RELICS: Dictionary[int, int] = {
	5000: 1,
	5001: 5,
	5002: 4,
	5003: 3,
	5004: 6,
	5005: 7,
	5006: 2,
	5007: 0
}

const CONSTELLATION_IDS: Dictionary[int, int] = {
	6000: 1,
	6001: 3,
	6002: 4,
	6003: 2,
}

const COMPASS_IDS: Dictionary[int, Array] = {
	3000: [2,3,4,5,7,17,21],
	3100: [11,12,13,14,15,20,27],
	3200: [6,10,22,23,24,25,26],
	3300: [0,1,8,9,16,18,19]
}

const DRAGON_ELEMENTS: Dictionary[int, GameGlobals.Element] = {
	7000: GameGlobals.Element.EARTH,
	7001: GameGlobals.Element.WATER,
	7002: GameGlobals.Element.SKY,
}

const EGG_CRACK_ITEM_ID:int = 8000
const ITEM_ASSET_DIR: String = "res://mods-unpacked/MayaXTG-Archipelago/assets/items/"
const ITEM_ASSETS: Dictionary[String, String] = {
	"Braziers": "braziersoul",
	"Rail Platforms": "gearsoul",
	"Mech": "mechsoul",
	"Moonlight Platforms": "moonblocksoul",
	"Moon Dust": "moon_dust",
	"Progressive Acorns+Squirrels": "progressive_acorn",
	"Acorns": "progressive_acorn",
	"Squirrels": "progressive_acorn",
	"Pulleys": "pulleysoul",
	"Ability: Frame Locking": "mapsoul",
	"Ability: Self Infusion": "playersoul",
	"Ability: Sleep": "sleepability",
	"Ability: Roll": "rollball",
	"Ability: Progressive Roll": "rollball",
	"Ability: Extended Bounds": "framesoul",
	"Ability: Dizzy": "dizzyclock",
	"Crystal Tiles": "crystalblocks",
	"Green Crystal Tiles": "greenblock",
	"Blue Crystal Tiles": "blueblock",
	"Yellow Crystal Tiles": "yellowblock",
	"Repel Stones": "sunstone-open",
	"Swinging Hammers": "hammersoul",
	"Moon Crate": "cratesoul",
	"Directional Blocks": "iceblocksoul",
	"Spring Platforms": "springsoul",
	
	"Porcupines": "porcupinesoul",
	"Worms": "wormsoul"
}

const MECHANISMS:Dictionary = {
	10000: "Pulleys",
	10001: "Directional Blocks",
	10002: "Bouncy Flowers",
	10003: "Moon Crate",
	10004: "Sliding Tiles",
	10005: "Pull Down Platforms",
	10006: "Acorns",
	10007: "Green Crystal Tiles",
	10008: "Blue Crystal Tiles",
	10009: "Yellow Crystal Tiles",
	10010: "Crystal Tiles",
	10011: "Submarine",
	10012: "Bubble Pumps",
	10013: "Low Gravity Wands",
	10014: "Repel Stones",
	10015: "Spring Platforms",
	10016: "Moonlight Platforms",
	10017: "Rail Platforms",
	10018: "Pipe Levers",
	10019: "Swinging Hammers",
	10020: "Mech",
	
		
}

const CRYSTAL_LOCATION_ID: Dictionary[GameGlobals.AlternatingTilesColor, int] = {
	 GameGlobals.AlternatingTilesColor.GREEN: 8005,
	 GameGlobals.AlternatingTilesColor.BLUE: 8006,
	 GameGlobals.AlternatingTilesColor.YELLOW: 8007
}

var traps: TrapManager
var puzzle_randomizer: PuzzleRandomizer
var palette_randomizer: PaletteRandomizer
var warnings: Warnings
var room_update_timer: Timer
var player_coords_timer: Timer

signal ap_goal_reached(goal: String)

static var instance: ArchipelagoManager

class RawCollectible extends RefCounted:
	var location_id: int
	var item_id: int
	var item_name: String
	var loc_name: String
	var node_name: String
	var type: String
	
	func _init(location_id: int, item_id:int, item_name: String, loc_name: String, node_name: String, type:String) -> void:
		self.location_id = location_id
		self.item_id = item_id
		self.item_name = item_name
		self.loc_name = loc_name
		self.node_name = node_name
		self.type = type
	
	func is_basic() -> bool:
		var basic_type: bool = self.type in ['Map', 'Conch', 'Lyre', 'Map Markers', 'Quill', 'Golden Quill', 'Yellow Orb', 'Red Orb', 'Blue Orb', 'Green Orb']
		var relic_placed_in_world: bool = self.item_name in ['Mirror Relic', 'Fruit Relic', 'Amulet Relic', 'Hourglass Relic', 'Wand Relic']
		return basic_type or relic_placed_in_world

var NODE_TO_ID: Dictionary[String, int] = {}

## This is for sprite overrides in ancient_conversation.gd
var ancient_collectibles: Dictionary[int, APWSClasses.NetworkItem] = {}

var scouts: Dictionary[int, APWSClasses.NetworkItem] = {}
var item_id_to_name_by_game: Dictionary[String, Dictionary] = {}
var item_name_to_id_by_game: Dictionary[String, Dictionary] = {}
var slot_info: Dictionary[int,APWSClasses.NetworkSlot] = {}

var collectibles: Array[RawCollectible] = []
var collectible_by_location_name: Dictionary[String, RawCollectible] = {}
var collectible_by_item_name: Dictionary[String, RawCollectible] = {}
var collectible_by_item_id: Dictionary[int, RawCollectible] = {}
var collectible_by_location_id: Dictionary[int, RawCollectible] = {}
var collectible_by_node_name: Dictionary[String, RawCollectible] = {}

# For disabling locations cause by a /collect
var ap_collectible_by_location_id: Dictionary[int, CollectableAP] = {}
var statue_by_location_id: Dictionary[int, MiniOrbStatue] = {}
var dragon_by_location_id: Dictionary[int, Dragon] = {}
var checkpoint_by_location_id: Dictionary[int, Checkpoint] = {}

var _setup_complete: bool = false
var _seed: String = ""
var _save: ArchipelagoSave
var _cached_orb_count: Dictionary[int, int] = {
	3000: 0,
	3100: 0,
	3200: 0,
	3300: 0,
}
var _cached_moon_fragment_count: int = 0
var _cached_golden_quill_count: int = 0
var _cached_items: Dictionary[int,int] = {}
var _skip_deathlink: bool = false
var _item_queue: Array[APWSClasses.NetworkItem] = []
var _is_processing_item: bool = false

signal abort_connection(reason: String)
signal collectable_deleted(collectable: Collectable)
signal mechanism_unlocked(item_name: String)

## Pass -1 to get the AP sprite without a warning
func get_sprite_override(item_id: int) -> Texture2D:
	match item_id:
		-1: return AP_SPRITE
		1000: return MAP_SPRITE
		1001: return CONCH_SPRITE
		1002: return LYRE_SPRITE
		1003: return MARKERS_SPRITE
		5000: return SKULL_SPRITE
		5001: return AMULET_SPRITE
		5002: return FRUIT_SPRITE
		5003: return MIRROR_SPRITE
		5004: return HOURGLASS_SPRITE
		5005: return WAND_SPRITE
		5006: return SCALES_SPRITE
		5007: return CROWN_SPRITE
		7000: return EARTH_EMBLEM_SPRITE
		7001: return WATER_EMBLEM_SPRITE
		7002: return STAR_EMBLEM_SPRITE
		7003: return CROWN_EMBLEM_SPRITE
		8000:
			var idx:int = min(2,get_next_egg_crack())
			return EGG_CRACK_SPRITES[idx]
		8003: return BRAZIERS_SPRITE
		_:
			match item_id / 1000:
				2: return PAGE_SPRITE
				3:
					match item_id / 100:
						30: return BLUE_ORB_SPRITE
						31: return GREEN_ORB_SPRITE
						32: return RED_ORB_SPRITE
						33: return YELLOW_ORB_SPRITE
				4: return GQUILL_SPRITE
				6: 
					match get_next_fragment():
						Collectable.Type.FRAGMENT_1: return MOON_FRAGMENT_1
						Collectable.Type.FRAGMENT_2: return MOON_FRAGMENT_2
						Collectable.Type.FRAGMENT_3: return MOON_FRAGMENT_3
						Collectable.Type.FRAGMENT_4: return MOON_FRAGMENT_4
					return MOON_FRAGMENT_1
	# Fallbacks
	var item_name: String = item_id_to_name_by_game["MONOMOON"][item_id]
	if item_name in ITEM_ASSETS:
		var base: String = ITEM_ASSET_DIR + ITEM_ASSETS[item_name]
		if ResourceLoader.exists(base + ".png"):
			return load(base + ".png")
	ModLoaderLog.warning("Item ID '%d' wasn't found, falling back to AP sprite" % item_id, ArchipelagoMod.LOG_NAME)
	return AP_SPRITE

static func get_next_egg_crack() -> int:
	return GameState.idols.size()

static func get_next_fragment() -> Collectable.Type:
	var fragment_types: Array[int] = [Collectable.Type.FRAGMENT_1, Collectable.Type.FRAGMENT_2, Collectable.Type.FRAGMENT_3, Collectable.Type.FRAGMENT_4]
	for i: int in fragment_types.size():
		if fragment_types[i] not in GameState.items:
			return fragment_types[i] as Collectable.Type
	# Fallback
	return Collectable.Type.FRAGMENT_4

func load_from_data_file(filename: String) -> Array[PackedStringArray]:
	var file :FileAccess = FileAccess.open("res://mods-unpacked/MayaXTG-Archipelago/assets/data/" + filename, FileAccess.READ)
	#var content :String = file.get_as_text()
	var lines:Array[PackedStringArray] = []
	while not file.eof_reached():
		var row: PackedStringArray = file.get_csv_line("\t")
		if len(row) > 1:
			lines.append(row)
	return lines

func _init() -> void:
	instance = self
	var pickups_csv: Array[PackedStringArray] = load_from_data_file("pickups.csv.txt")
	
	for line:PackedStringArray in pickups_csv:
		var ap_id:int = int(line[0])
		var item_name:String = line[1]
		var loc_name:String =  line[2]
		var type: String = line[5]
		var node_name:String = line[6]
		var item_id:int = ap_id
		if item_name in collectible_by_item_name:
			# A duplicate item (i.e. orb) only first id is kept for item id
			item_id = collectible_by_item_name[item_name].item_id
		var raw:RawCollectible = RawCollectible.new(ap_id, item_id, item_name, loc_name, node_name, type)
		collectibles.append(raw)
		collectible_by_location_name[loc_name] = raw
		collectible_by_location_id[ap_id] = raw
		if raw.is_basic():
			collectible_by_node_name[node_name] = raw
		if item_name not in collectible_by_item_name:
			collectible_by_item_name[item_name] = raw
			collectible_by_item_id[item_id] = raw

func _ready() -> void:
	ArchipelagoMod.instance.ws.packet_connected.connect(_on_packet_connected)
	ArchipelagoMod.instance.ws.packet_room_info.connect(_on_packet_room_info)
	ArchipelagoMod.instance.ws.packet_room_update.connect(_on_packet_room_update)
	ArchipelagoMod.instance.ws.packet_data_package.connect(_on_packet_data_package)
	ArchipelagoMod.instance.ws.packet_bounced.connect(_on_packet_bounced)
	ArchipelagoMod.instance.ap_item_received.connect(_on_ap_item_received)
	ArchipelagoMod.instance.ap_location_collected.connect(_on_ap_location_collected)
	GameSignals.request_save_game.connect(_on_request_save_game)
	GameSignals.helped_dragon.connect(_on_helped_dragon)
	GameSignals.player_crushed.connect(_on_player_died)
	GameSignals.player_drowned.connect(_on_player_died)
	GameSignals.player_killed_by_curse.connect(_on_player_died)
	GameSignals.player_entered_dead_zone.connect(func(p:MovementController,_a:Area2D)->void:_on_player_died(p))
	GameSignals.entered_new_room.connect(_on_entered_new_room)
	ap_goal_reached.connect(_on_ap_goal_reached)
	# moving process priority so we can stop roll on the same frame as it starts
	process_physics_priority = 100
	
	if not is_instance_valid(palette_randomizer):
		palette_randomizer = preload("res://mods-unpacked/MayaXTG-Archipelago/scripts/palette_randomizer.gd").new()
		add_child(palette_randomizer)
	if not is_instance_valid(puzzle_randomizer):
		puzzle_randomizer = preload("res://mods-unpacked/MayaXTG-Archipelago/scripts/puzzle_randomizer.gd").new()
		add_child(puzzle_randomizer)
	
	if not is_instance_valid(warnings):
		warnings = preload("res://mods-unpacked/MayaXTG-Archipelago/scripts/warnings.gd").new()
		add_child(warnings)
	
	# set up warp to start
	GameSignals.add_user_signal("warp_to_start")
	GameSignals.connect("warp_to_start", _on_warp_to_start)
	
	# Datastorage timers
	if not is_instance_valid(room_update_timer):
		room_update_timer = Timer.new()
		room_update_timer.autostart = false
		room_update_timer.one_shot = true
		add_child(room_update_timer)
		room_update_timer.timeout.connect(_on_room_update_timer)
	if not is_instance_valid(player_coords_timer):
		player_coords_timer = Timer.new()
		player_coords_timer.wait_time = 5.0
		player_coords_timer.autostart = true
		add_child(player_coords_timer)
		player_coords_timer.timeout.connect(_on_player_coords_timer)
		

func _is_in_start_limbo() -> bool:
	return GameGlobals.room_index.y == 20\
	and GameGlobals.room_index.x >= 19\
	and GameGlobals.room_index.x <= 21

func _on_warp_to_start() -> void:
	if _is_in_start_limbo():
		return

	var spawn: Vector2 = GameGlobals.current_region.spawn_points[1].global_position
	GameGlobals.player.global_position = spawn
	GameGlobals.player.velocity = Vector2.ZERO
	GameGlobals.player.stop_sliding()
	if GameGlobals.moon.is_locked():
		GameGlobals.moon.force_release()
	GameGlobals.moon.is_big_light = false
	
func _on_request_save_game() -> void:
	if _save != null:
		_save.save_to_disk(_seed, ArchipelagoMod.instance.player_id)

func _on_packet_room_info(packet: APWSClasses.RoomInfo) -> void:
	_seed = packet.seed_name

func get_seed() -> String:
	return _seed

func _on_packet_data_package(packet: APWSClasses.DataPackage) -> void:
	#ModLoaderLog.info(JSON.stringify(packet.data, "\t"), ArchipelagoMod.LOG_NAME)
	var games: Dictionary = packet.data["games"]
	for game: String in games:
		var item_id_to_name: Dictionary = {}
		var item_name_to_id: Dictionary = {}
		var item_name_to_float:Dictionary = games[game]["item_name_to_id"]
		for item_name:String in item_name_to_float:
			var item_id: int = int(item_name_to_float[item_name])
			item_name_to_id[item_name] = item_id
			item_id_to_name[item_id] = item_name
			
		item_id_to_name_by_game[game] = item_id_to_name
		item_name_to_id_by_game[game] = item_name_to_id

class Goal:
	## Receive the 4 moon pieces and reunite the moon
	const FIX_MOON:String = "Fix Moon"
	## Activate all earth pillars, open all chests, activate all fountains
	## then obtain the Crown Relic at the Sky Shrine
	const CROWN:String = "Crown"
	## Obtain all 8 relics and all 28 orbs, activate the 3 OOB statues and hatch the dragon egg
	const FULL_MOON:String = "Full Moon"

var slot_data: Dictionary = {}
var goals: Array[String]

func _on_packet_connected(packet: APWSClasses.Connected) -> void:
	if not get_tree().node_added.is_connected(_on_node_added):
		get_tree().node_added.connect(_on_node_added)
	_setup_complete = false
	_number_puzzles.clear()
	
	_save = ArchipelagoSave.load_from_disk(_seed, packet.slot)
	slot_data = packet.slot_data
	goals.assign(slot_data['goals'])
	slot_info = packet.slot_info
	
	var all_location_ids: Array[int] = packet.checked_locations + packet.missing_locations	
	for item: APWSClasses.NetworkItem in await ArchipelagoMod.instance.get_location_scouts(all_location_ids):
		scouts[item.location] = item
	
	for i:int in _save.locations:
		# in case we disconnect during play
		ArchipelagoMod.instance.ws.queue_send_location(i)
	
	# Someone collected from our world while offline
	for location_id:int in packet.checked_locations:
		if location_id not in _save.locations:
			_save.locations.append(location_id)
	
	# Instatiates the trap manager, it needs slot data
	if not is_instance_valid(traps):
		traps = preload("res://mods-unpacked/MayaXTG-Archipelago/scripts/traps.gd").new()
		add_child(traps)

func _on_packet_room_update(packet: APWSClasses.RoomUpdate) -> void:
	# Someone just collected from our world
	for location_id:int in packet.checked_locations:
		if location_id not in _save.locations:
			_save.locations.append(location_id)
			# Find and disable the location in the world
			disable_location_if_ap_collectible(location_id)
			disable_location_if_statue(location_id)
			disable_location_if_dragon(location_id)
			disable_location_if_checkpoint(location_id)
			disable_location_if_constellation(location_id)

func _is_deathlink_valid(prev: float, next: float) -> bool:
	return absf(prev - next) >= 0.01

func _is_deathlink_safe() -> bool:
	if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_COMPLETE:
		return false
	if _is_in_start_limbo():
		return false
	if not GameGlobals.player.enable_input:
		return false
	if not GameGlobals.inventory.allow_to_open:
		return false
	return true

func _on_packet_bounced(packet: APWSClasses.Bounced) -> void:
	ModLoaderLog.debug("packet.tags:%s _last_deathlink:%s unix_time:%s" % [packet.tags, ArchipelagoMod.instance.ws._last_deathlink, Time.get_unix_time_from_system()], ArchipelagoMod.LOG_NAME)
	if packet.tags.has("DeathLink") and ArchipelagoMod.instance.ws.deathlink_enabled:
		if not _is_deathlink_valid(ArchipelagoMod.instance.ws._last_deathlink, packet.data['time']):
			ModLoaderLog.debug("Skipping DeathLink as time was approximately the same as last sent", ArchipelagoMod.LOG_NAME)
			return
		if not _is_deathlink_safe():
			ModLoaderLog.debug("Skipping DeathLink as the game state makes it unsafe to kill player", ArchipelagoMod.LOG_NAME)
			return
		var cause: String = packet.data.get("cause", "")
		if cause.is_empty():
			cause = packet.data['source'] + " died."
		ModLoaderLog.info("Received DeathLink packet: %s" % cause, ArchipelagoMod.LOG_NAME)
		_skip_deathlink = true
		ArchipelagoMod.instance.ws._last_deathlink = packet.data['time']
		GameSignals.player_crushed.emit(GameGlobals.player)

func _on_entered_new_room(_room_index: Vector2i) -> void:
	room_update_timer.start(2)

func _on_room_update_timer() -> void:
	if not GameGlobals.room_index:
		return
	if not ArchipelagoMod.instance.ws.is_connected_to_ap():
		return
	
	var room_index: Vector2i = GameGlobals.room_index
	var key: String = "monomoon_%d_%s" % [ArchipelagoMod.instance.player_id, ArchipelagoMod.instance.ws.slot]
	var values: Dictionary[String, int] = {
		"room_x": room_index.x,
		"room_y": room_index.y
	}

	ArchipelagoMod.instance.ws.datastorage_set(key, values)

func _on_player_coords_timer() -> void:
	if not GameGlobals.player:
		return
	if not ArchipelagoMod.instance.ws.is_connected_to_ap():
		return
	
	var pos: Vector2i = GameGlobals.player.global_position
	var key: String = "monomoon_%d_%s" % [ArchipelagoMod.instance.player_id, ArchipelagoMod.instance.ws.slot]
	var values: Dictionary[String, int] = {
		"player_x": pos.x,
		"player_y": pos.y
	}

	ArchipelagoMod.instance.ws.datastorage_set(key, values)

# this could probably be done directly in the websocket but I'd have to track
# skipping death link there instead, can't be bothered lamo
func _on_player_died(_player: MovementController) -> void:
	if not ArchipelagoMod.instance.ws.deathlink_enabled: return
	
	if _skip_deathlink:
		_skip_deathlink = false
		ModLoaderLog.debug("Player died via DeathLink, skipping emission", ArchipelagoMod.LOG_NAME)
	else:
		ModLoaderLog.debug("Player died, sending death link", ArchipelagoMod.LOG_NAME)
		ArchipelagoMod.instance.ws.deathlink_time = Time.get_unix_time_from_system()

func disable_location_if_constellation(location_id:int) -> void:
	if location_id in CONSTELLATION_IDS:
		GameState.constellation_solved(CONSTELLATION_IDS[location_id])

func disable_location_if_checkpoint(location_id:int)->void:
	var cp: Checkpoint = checkpoint_by_location_id.get(location_id)
	if is_instance_valid(cp):
		cp.restore_original_texture()

func disable_location_if_ap_collectible(location_id:int)->void:
	var ap: CollectableAP = ap_collectible_by_location_id.get(location_id)
	if is_instance_valid(ap):
		ap.collected.emit()
		ap._collected = true
		ap.queue_free()
		collectable_deleted.emit(ap)

func disable_location_if_statue(location_id:int)->void:
	var statue: MiniOrbStatue = statue_by_location_id.get(location_id)
	if statue:
		statue.disable()

func disable_location_if_dragon(location_id:int)->void:
	if location_id in DRAGON_ELEMENTS:
		GameSignals.helped_dragon.emit(DRAGON_ELEMENTS[location_id])
	
	var dragon: Dragon = dragon_by_location_id.get(location_id)
	if dragon:
		dragon.animation_player.play(&"after_moon")
		dragon.interact_area.set_not_interactable()

var _number_puzzles: Dictionary[int, Node2D] = {}
var _number_puzzle_7: Dictionary[String, Node2D] = {}
var _mesh_book: MeshBook
var _castle_power_device: CastlePowerDevice
var _checkpoint_engineer_tower: Checkpoint
var _engineer_tower: EngineerTower
var _interactables: Array[Interactable] = []
var _sliding_platform_tiles: TileMapLayer
var _swinging_hammers: Array[SwingingPlatform] = []

func disable_collected_npc_locations()-> void:
	for location_id:int in _save.locations:
		disable_location_if_constellation(location_id)
		disable_location_if_dragon(location_id)

func set_custom_spawn()->void:
	if slot_data.get("random_start_location", false):
		var spawn: Node2D = get_tree().current_scene.get_node('Outside/OutsideLevel/SpawnPoints/Point1')
		spawn.global_position.x = slot_data.get("spawn_x")
		spawn.global_position.y = slot_data.get("spawn_y")
		ModLoaderLog.info("Setting spawn to %s" % spawn.name, ArchipelagoMod.LOG_NAME)

func _get_shrine_riddle_child(node:Node) -> ShrineRiddleNumbers:
	var children:Array[Node] = node.get_children()
	for child:Node in children:
		if child is ShrineRiddleNumbers:
			return child
	return null
	
func _has_shrine_riddle_as_child(node:Node) -> bool:
	if not node.has_node("RiddleSprite"):
		return false
	return is_instance_valid(_get_shrine_riddle_child(node))


const NECESSARY_ITEM_FOR: Dictionary[String, String] = {
	"MovablePlatformButton": "Rail Platforms",
	"Lift": "Pulleys",
	"LiftAP": "Pulleys",
	"PullDownPlatform": "Pull Down Platforms",
	"Bubble": "Bubble Pumps",
	"BubblePump": "Bubble Pumps",
	"RecallDevice": "Submarine",
	"DirectedPlatform": "Directional Blocks",
	"SpringPlatform": "Spring Platforms",
	"GravityZone": "Low Gravity Wands",
	"MoonCrate": "Moon Crate",
	"Valve": "Pipe Levers",
	"SlidingTile": "Sliding Tiles",
	#"MechRespawnHandle": "Mech"
}

func _is_swamp_bubble(node: Node2D) -> bool:
	if node is not Bubble:
		return false
	var sprite: Sprite2D = node.get_node('SpriteParent/Sprite')
	return sprite.texture.resource_path == "res://gg/textures/game/npcs/swamp_doctor/bubble.png"

func _hook_into_interactables() -> void:
	if not ArchipelagoManager.instance.is_shuffle_mechanisms():
		return

	while _sliding_platform_tiles.get_children().is_empty():
		await get_tree().process_frame
	for tile:SlidingTile in _sliding_platform_tiles.get_children():
		_interactables.append(tile.get_node("InteractArea"))
	
	for i:Interactable in _interactables:
		if not is_instance_valid(i):
			continue
		var connected:Array = i.interacted.get_connections()
		for c:Dictionary in connected:
			var callable:Callable = c.get("callable")
			var flags:int = c.get("flags")
			i.interacted.disconnect(callable)
			i.interacted.connect(func (moon: Moon) -> void:
				var mechanism_name: String = i.owner.get_script().get_global_name()
				if mechanism_name == "WorldButton" and i.owner.owner:
					mechanism_name = i.owner.owner.get_script().get_global_name()
				ModLoaderLog.debug("Potentially locked mechanism clicked (%s)" % [mechanism_name], ArchipelagoMod.LOG_NAME)

				if not _is_swamp_bubble(i.owner) and mechanism_name in NECESSARY_ITEM_FOR:
					if have_item(NECESSARY_ITEM_FOR[mechanism_name]):
						callable.call(moon)
				else:
					callable.call(moon)
					
			, flags)
			

func _on_node_added(node: Node) -> void:
	if node.name == "OutsideLevel":
		# stuff that needs editing before the instantiated nodes call _ready()
		disable_collected_npc_locations()
		set_custom_spawn()
		node.ready.connect(_on_outside_level_ready, CONNECT_ONE_SHOT)

	if node.get_parent().name == "PuzzleMurals":
		if _has_shrine_riddle_as_child(node):
			_number_puzzles[_get_shrine_riddle_child(node).id] = node
		elif node.name == "PuzzleMuralDotsLeft":
			_number_puzzle_7["left"] = node
		elif node.name == "PuzzleMuralDotsMid":
			_number_puzzle_7["mid"] = node
		elif node.name == "PuzzleMuralDotsRight":
			_number_puzzle_7["right"] = node
		elif node.name == "ShrineRiddleNumbersX2":
			_number_puzzle_7["numbers"] = node
		
	if node is MeshBook:
		_mesh_book = node
	if node is CastlePowerDevice:
		_castle_power_device = node
	if node.name == 'CheckpointEngineerTower':
		_checkpoint_engineer_tower = node
	if node is EngineerTower:
		_engineer_tower = node
	
	if node.name == &"CoverFrontInside" and node.get_parent() is MeshBook:
		var parent: MeshBook = node.get_parent()
		var new: Node2D = load("res://mods-unpacked/MayaXTG-Archipelago/scenes/book_cover_item_tracker.tscn").instantiate()
		node.name = "CoverFrontInside_"
		new.name = "CoverFrontInside"
		
		node.queue_free()
		parent.add_child.call_deferred(new)
		new.ready.connect(func() -> void:
			parent.move_child(new, 1)
		)
	
	if node is Collectable and node is not CollectableAP:
		var location: int
		if node is CollectableTrophy:
			match node.id:
				ArchipelagoMod.RelicType.Skull:
					location = collectible_by_item_name["Skull Relic"].location_id
				ArchipelagoMod.RelicType.Scales:
					location = collectible_by_item_name["Scales Relic"].location_id
				ArchipelagoMod.RelicType.Crown:
					location = collectible_by_item_name["Crown Relic"].location_id
				_:
					location = collectible_by_node_name[node.name].location_id
		else:
			if not collectible_by_node_name.has(node.name):
				if node.name == "CollectableBook":
					# We ignore the book.
					return
				ModLoaderLog.error("Missing location: %s (%s)" % [node.name, node.get_path()], ArchipelagoMod.LOG_NAME)
				return
			else:
				location = collectible_by_node_name[node.name].location_id
		
		if node.get_parent() is SkyShrine:
			node.get_parent().trophy_position = node.global_position
		
		if location in _save.locations:
			ModLoaderLog.info("Skipping location %d as it's already collected" % location, ArchipelagoMod.LOG_NAME)
			node.queue_free()
			return
		
		var item: APWSClasses.NetworkItem = scouts[location]
		var ap: CollectableAP
		if item.player == ArchipelagoMod.instance.player_id:
			ap = CollectableAP.create_new(location, scouts[location].item)
			ModLoaderLog.debug("Replaced collectable '%s' with local item %d" % [node.name, scouts[location].item], ArchipelagoMod.LOG_NAME)
		else:
			ap = CollectableAP.create_new(location, -1)
			ModLoaderLog.debug("Replaced collectable '%s' with remote item" % [node.name], ArchipelagoMod.LOG_NAME)
		ap.name = node.name
		ap.position = node.position
		ap.visible = node.visible # Used by the collectable in the Cabin Library
		ap.process_mode = node.process_mode # Used by the collectable in the Cabin Library
		ap.z_index = node.z_index
		if "is_in_darkness" in node:
			ap.is_in_darkness = node.is_in_darkness
		
		if node.get_parent() is SkyShrine:
			node.get_parent().trophy_override = ap
		
		ap_collectible_by_location_id[location] = ap
		
		node.name = "BEINGDELETED"
		node.add_sibling.call_deferred(ap)
		node.queue_free()
	
	if node is Interactable:
		_interactables.append(node)
	if node is TileMapLayer and node.name == "SlidingPlatformTiles":
		_sliding_platform_tiles = node
	if node is SwingingPlatform:
		_swinging_hammers.append(node)

func _apply_dizzy_ability() -> void:
	if not is_shuffle_abilities():
		return
	var dizzy_unlocked: bool = have_item("Ability: Dizzy")
	GameGlobals.player.can_be_dizzy = dizzy_unlocked
	GameGlobals.player.dizzy_duration = 9999 if dizzy_unlocked else 0

func has_unlocked_offscreen_moon() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_item('Ability: Extended Bounds')

func has_unlocked_frame_locking() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_item('Ability: Frame Locking')

func has_unlocked_sleep() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_item('Ability: Sleep')

func has_unlocked_roll() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_items('Ability: Progressive Roll', 1) or have_item('Ability: Roll')

func has_unlocked_roll_bonk() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_items('Ability: Progressive Roll', 2) or have_item('Ability: Roll')

func has_unlocked_roll_smash() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_items('Ability: Progressive Roll', 3) or have_item('Ability: Roll')

func has_unlocked_eye_infusion() -> bool:
	if not is_shuffle_abilities():
		return true
	return have_item('Ability: Self Infusion')

func has_unlocked_acorns() -> bool:
	if not is_shuffle_mechanisms():
		return true
	if is_shuffle_creatures():
		return have_items('Progressive Acorns+Squirrels', 1)
	return have_item('Acorns')

func has_unlocked_squirrels() -> bool:
	if not is_shuffle_creatures():
		return true
	if is_shuffle_mechanisms():
		return have_items('Progressive Acorns+Squirrels', 2)
	return have_item('Squirrels')
	


func _apply_randomize_puzzles() -> void:
	if slot_data.get("randomize_puzzles", false):
		puzzle_randomizer.init_seed()
		puzzle_randomizer.randomize_power_switch(_mesh_book, _castle_power_device)
		puzzle_randomizer.randomize_diamond_wall(_mesh_book)
		for puzzle_id:int in puzzle_randomizer.number_puzzle_funcs:
			var puzzle_node: Node2D = _number_puzzles[puzzle_id]
			var puzzle_sprite: Sprite2D = puzzle_node.get_node("RiddleSprite")
			var shrine_riddle_numbers: ShrineRiddleNumbers = _get_shrine_riddle_child(puzzle_node)
			var randomize_number_puzzle:Callable = puzzle_randomizer.number_puzzle_funcs[puzzle_id]
			randomize_number_puzzle.call(puzzle_sprite, shrine_riddle_numbers)
		puzzle_randomizer.randomize_number_puzzle_7(_number_puzzle_7)
		puzzle_randomizer.finalize_number_puzzles(
			_number_puzzles[8], 
			_get_shrine_riddle_child(_number_puzzles[3]),
			_get_shrine_riddle_child(_number_puzzles[4]),
			_get_shrine_riddle_child(_number_puzzles[5])
		)

func _apply_tower_fix() -> void:
	# Fix tower checkpoint broken by overwrites
	_engineer_tower.inside_checkpoints.clear()
	_engineer_tower.inside_checkpoints.append(_checkpoint_engineer_tower)

func _sync_with_save() -> void:
	# Check orbs
	for item_id:int in COMPASS_IDS:
		var n_ap:int = _save.orbs[item_id]
		var n_game:int = 0
		for orb_id:int in GameState.orbs.data:
			if orb_id in COMPASS_IDS[item_id]:
				n_game += 1
		if n_game < n_ap:
			ModLoaderLog.warning("Attempt to fix discrepency: %d (game) vs %d (ap) for item id %d" % [n_game, n_ap, item_id], ArchipelagoMod.LOG_NAME)
			_save.orbs[item_id] = n_game

	# Check inventory items
	var item_id_to_type: Dictionary[int, Collectable.Type] = {
		1000: Collectable.Type.MAP,
		1001: Collectable.Type.CONCH,
		1002: Collectable.Type.INSTRUMENT,
		1003: Collectable.Type.MARKERS
	}
	for item_id: int in item_id_to_type:
		var type:Collectable.Type = item_id_to_type.get(item_id, null)
		var ap_got:bool = _save.items.get(item_id, 0) > 0
		if ap_got and type not in GameState.items:
			var item_name: String = item_id_to_name_by_game["MONOMOON"][item_id]
			ModLoaderLog.warning("Attempt to fix discrepency: missing %s" % [item_name], ArchipelagoMod.LOG_NAME)
			_save.items[item_id] = 0
	
	# Check moon fragments
	var n_game_frags: int = 0
	for item_type: Collectable.Type in GameState.items:
		if item_type == Collectable.Type.FRAGMENT_1 \
		or item_type == Collectable.Type.FRAGMENT_2 \
		or item_type == Collectable.Type.FRAGMENT_3 \
		or item_type == Collectable.Type.FRAGMENT_4:
			n_game_frags += 1
	##NOTE: Fixing moon removes them from GameState!
	if GameState.DoorType.SKY_MOON in GameState.open_doors:
		n_game_frags = 4
	if _save.moon_fragments > n_game_frags:
		ModLoaderLog.warning("Attempt to fix discrepency: %d (game) vs %d (ap) moon fragments" % [n_game_frags, _save.moon_fragments], ArchipelagoMod.LOG_NAME)
		_save.moon_fragments = n_game_frags
		
	# Check golden quills
	if GameState.golden_quills.size() < _save.golden_quills:
		ModLoaderLog.warning("Attempt to fix discrepency: %d (game) vs %d (ap) golden quills" % [GameState.golden_quills.size(), _save.golden_quills], ArchipelagoMod.LOG_NAME)
		_save.golden_quills = GameState.golden_quills.size()
	
	# Check pages
	for item_id: int in PAGE_TYPE:
		var book_page: BookPage.Type = PAGE_TYPE[item_id]
		if _save.items.get(item_id, 0) > 0  and not GameState.book.has(book_page):
			var item_name: String = item_id_to_name_by_game["MONOMOON"][item_id]
			ModLoaderLog.warning("Attempt to fix discrepency: missing %s" % [item_name], ArchipelagoMod.LOG_NAME)
			_save.items[item_id] = 0

	# Check Relics
	for item_id: int in RELICS:
		var relic_id:int = RELICS[item_id]
		if _save.items.get(item_id, 0) > 0  and not GameState.trophies.has(relic_id):
			var item_name: String = item_id_to_name_by_game["MONOMOON"][item_id]
			ModLoaderLog.warning("Attempt to fix discrepency: missing %s" % [item_name], ArchipelagoMod.LOG_NAME)
			_save.items[item_id] = 0
	
	# Check Braziers
	if _save.items.get(8003, 0) > 0 and GameState.DoorType.TORCHES_SWITCH not in GameState.open_doors:
		ModLoaderLog.warning("Attempt to fix discrepency: missing Braziers", ArchipelagoMod.LOG_NAME)
		_save.items[8003] = 0

	# Check Egg cracks
	if _save.items.get(8000, 0) > GameState.idols.size():
		ModLoaderLog.warning("Attempt to fix discrepency: missing Egg Crack", ArchipelagoMod.LOG_NAME)
		_save.items[8000] = GameState.idols.size()

func _disable_swinging_hammers() -> void:
	if not is_shuffle_mechanisms():
		return 
	if have_item("Swinging Hammers"):
		return
	for s:SwingingPlatform in _swinging_hammers:
		s.speed_factor = 0
		

func _apply_randomize_palette() -> void:
	palette_randomizer.reset_all()
	if slot_data.get("randomize_player_palette", false):
		palette_randomizer.apply()

func _on_outside_level_ready() -> void:
	if get_tree().node_added.is_connected(_on_node_added):
		get_tree().node_added.disconnect(_on_node_added)
	
	_apply_dizzy_ability()
	_apply_randomize_puzzles()
	_apply_tower_fix()
	_apply_randomize_palette()
	
	# If player switches save file, try and keep ap save in sync
	_sync_with_save()	
	_hook_into_interactables()
	_disable_swinging_hammers()
	
	_setup_complete = true
	ModLoaderLog.info("Modding world complete", ArchipelagoMod.LOG_NAME)

func is_shuffle_abilities() -> bool:
	return slot_data["shuffle_abilities"]

func is_shuffle_mechanisms() -> bool:
	return slot_data["shuffle_mechanisms"]

func is_shuffle_creatures() -> bool:
	return slot_data["shuffle_creatures"]

func is_checkpoint_sanity() -> bool:
	return slot_data["checkpoint_sanity"]

func is_setup_complete() -> bool:
	return _setup_complete

func _on_ap_location_collected(location: int) -> void:
	while not _setup_complete:
		ModLoaderLog.debug("Collected location before setup, sleeping", ArchipelagoMod.LOG_NAME)
		await get_tree().create_timer(5.0).timeout
	
	if location in _save.locations:
		ModLoaderLog.debug("Location %d already collected" % location, ArchipelagoMod.LOG_NAME)
		return
	_save.locations.append(location)

func _on_ap_item_received(network_item: APWSClasses.NetworkItem) -> void:
	_item_queue.append(network_item)

func _process_item_queue() -> void:
	var network_item: APWSClasses.NetworkItem = _item_queue.pop_front()
	if network_item == null: return
	ModLoaderLog.debug("process item queue %s" % network_item, ArchipelagoMod.LOG_NAME)
	_is_processing_item = true
	
	var item: int = network_item.item

	if item / 1000 == 3:
		if _cached_orb_count[item] >= MAX_ORB_COUNT:
			ModLoaderLog.debug("Skipping receiving orb %d as cached count >= max count" % item, ArchipelagoMod.LOG_NAME)
			return
		_cached_orb_count[item] += 1
		if _cached_orb_count[item] <= _save.orbs[item]:
			ModLoaderLog.debug("Skipping receiving orb %d as cached count <= acquired count" % item, ArchipelagoMod.LOG_NAME)
			return
		_save.orbs[item] += 1
	# moon fragments share an id right? Should be `elif item == 6000`
	elif item / 1000 == 6:
		_cached_moon_fragment_count += 1
		if _cached_moon_fragment_count <= _save.moon_fragments:
			ModLoaderLog.debug("Skipping receiving moon fragment %d as cached count <= acquired count" % item, ArchipelagoMod.LOG_NAME)
			return
		_save.moon_fragments += 1
	elif item == 4000:
		_cached_golden_quill_count += 1
		if _cached_golden_quill_count <= _save.golden_quills:
			ModLoaderLog.debug("Skipping receiving Golden Quill as cached count <= acquired count", ArchipelagoMod.LOG_NAME)
			return
		_save.golden_quills += 1
	elif item in _save.items:
		ModLoaderLog.debug("Received item %d" % item, ArchipelagoMod.LOG_NAME)
		_cached_items[item] = _cached_items.get(item, 0) + 1
		if _cached_items[item] <= _save.items.get(item, 0):
			ModLoaderLog.debug("Skipping receiving item %d as cached count <= acquired count" % item, ArchipelagoMod.LOG_NAME)
			return
		_save.items[item] = _save.items.get(item, 0) + 1
	else:
		_cached_items[item] = _cached_items.get(item, 0) + 1
		_save.items[item] = _save.items.get(item, 0) + 1
	
	var c: Collectable # for some items we instiate a temp vanilla collectible to emit a signal
	var pause_for_orb := false
	var show_popup: bool = false
	match item:
		1: pass
		1000: c = preload("res://gg/scenes/game/collectables/collectable_map.tscn").instantiate()
		1001: c = preload("res://gg/scenes/game/collectables/collectable_conch.tscn").instantiate()
		1002: c = preload("res://gg/scenes/game/collectables/collectable_instrument.tscn").instantiate()
		1003: c = preload("res://gg/scenes/game/collectables/collectable_markers.tscn").instantiate()
		_:
			match item / 1000:
				2:
					c = preload("res://gg/scenes/game/collectables/orb/collectable_page.tscn").instantiate()
					c.page_type = PAGE_TYPE[item]
					SoundBus.page_collect.play()
				3:
					c = preload("res://gg/scenes/game/collectables/orb/collectable_orb.tscn").instantiate()
					c.id = COMPASS_IDS[item][_save.orbs[item] - 1]
					match item / 100:
						30:
							c.orb_color = CollectableOrb.OrbColor.BLUE
						31:
							c.orb_color = CollectableOrb.OrbColor.GREEN
						32:
							c.orb_color = CollectableOrb.OrbColor.RED
						33:
							c.orb_color = CollectableOrb.OrbColor.YELLOW
					
					var total_orbs: int = _save.orbs.values().reduce(func(a,b):return a+b, 0)
					pause_for_orb = total_orbs > 1
				4:
					c = preload("res://gg/scenes/game/collectables/orb/collectable_golden_quill.tscn").instantiate()
					c.id = _save.golden_quills - 1
					SoundBus.golden_page_collect.play()
				5:
					c = preload("res://gg/scenes/game/collectables/trophy/collectable_trophy.tscn").instantiate()
					c.id = RELICS[item]
					c.frame = RELICS[item]
					# I think I can skip assigning the achievement? Probably
					show_popup = true
					
				6: 
					c = CollectableMoonFragment.new()
					c.display_name = 'MOONFRAGMENT'
					c.update_progressive_type()
					# vanilla signal will create a moon fragment popup that leads into inventory opening
				7: 
					GameGlobals.inventory.book.mesh_book.book_front_cover._on_ap_item_received(network_item)
					# Handled in [BookFrontCoverOverwrite]
					# Which might not be collected yet if the book is uncollected,
					# which is why this check is necessary (maybe):
					if not GameGlobals.inventory.visible and not GameGlobals.player.is_picking_up_item: 
						return
					# Wait for book to close
					while true:
						await GameGlobals.inventory.visibility_changed
						if not GameGlobals.inventory.visible: break
					return
				8:
					if item == 8003:
						GG.append_if_unique(GameState.open_doors, GameState.DoorType.TORCHES_SWITCH)
						GameSignals.door_opened.emit(GameState.DoorType.TORCHES_SWITCH)
						show_popup = true
					elif item == 8000:
						if GameState.idols.size() < 3:
							var idx:int = GameState.idols.size()
							GameState.idols.add(idx)
							var temp_statue:MiniOrbStatue = load("res://gg/scenes/game/environment/trophies_statue/mini_orb_statue.tscn").instantiate()
							await temp_statue.ap_apply_vanilla_interact(idx)
							temp_statue.queue_free()
							return
					else:
						show_popup = true
				10:
					if item in MECHANISMS:
						mechanism_unlocked.emit(MECHANISMS[item])
					match item:
						10007:
							GameSignals.magic_grid_solved.emit(GameGlobals.AlternatingTilesColor.GREEN)
						10008:
							GameSignals.magic_grid_solved.emit(GameGlobals.AlternatingTilesColor.BLUE)
						10009:
							GameSignals.magic_grid_solved.emit(GameGlobals.AlternatingTilesColor.YELLOW)
						10010:
							GameSignals.magic_grid_solved.emit(GameGlobals.AlternatingTilesColor.GREEN)
							GameSignals.magic_grid_solved.emit(GameGlobals.AlternatingTilesColor.BLUE)
							GameSignals.magic_grid_solved.emit(GameGlobals.AlternatingTilesColor.YELLOW)
						10019:
							for s:SwingingPlatform in _swinging_hammers:
								s.speed_factor = 1.3
					show_popup = true
					
				12:
					_apply_dizzy_ability()
					show_popup = true
				13:
					traps.trigger(item)
					#show_popup = true
				_:
					show_popup = true
				
	if show_popup:
		ModLoaderLog.debug("Showing popup for incoming item id %d" % item, ArchipelagoMod.LOG_NAME)
		await show_popup_for_item(get_item_info_for_incoming(network_item))
	
	if c != null:
		# Calls the collectable's (not CollectableAP's) code to actually receive the item.
		GameSignals.collectable_collected.emit(c)
		c.queue_free()
		if pause_for_orb:
			while true:
				var i: int = await GameSignals.player_using_item
				if i == 0: break
		else:
			if not GameGlobals.inventory.visible and not GameGlobals.player.is_picking_up_item: 
				return

			while true:
				await GameGlobals.inventory.visibility_changed
				if not GameGlobals.inventory.visible: break

func is_goal_fix_moon() -> bool:
	return len(goals) == 1 and goals[0] == Goal.FIX_MOON

func _on_ap_goal_reached(goal: String) -> void:
	if len(goals) == 1 and goals[0] == goal:
		ArchipelagoMod.instance.ws.send_goal()
	elif len(goals) > 1:
		var success: bool = true
		for g:String in goals:
			match g:
				Goal.FIX_MOON:
					success = success and GameState.DoorType.SKY_MOON in GameState.open_doors
				Goal.CROWN:
					success = success and GameState.is_constellation_solved(5)
				Goal.FULL_MOON:
					success = success and GameState.DoorType.STATUE_ORB_BROKEN in GameState.open_doors
		if success:
			ArchipelagoMod.instance.ws.send_goal()

func _on_helped_dragon(element: GameGlobals.Element)->void:
	var location_id: int = -1
	match element:
		GameGlobals.Element.EARTH:
			location_id = 7000
		GameGlobals.Element.WATER:
			location_id = 7001
		GameGlobals.Element.SKY:
			location_id = 7002
	if not has_checked_location(location_id):
		check_location_with_popup(location_id)

static func item_colour_from_scout(scout: APWSClasses.NetworkItem) -> Color:
	if scout.flags & 0b0001 == 0b0001:
		return COLOUR_PROGRESSION
	elif scout.flags & 0b0010 == 0b010:
		return  COLOUR_USEFUL
	elif scout.flags & 0b0100 == 0b100:
		return COLOUR_TRAP
	else:
		return  COLOUR_FILLER

class ItemDisplayInfo:
	var player_name: String
	var item_name: String
	var colour: Color
	var icon: Texture2D

func _get_item_info_for(item:APWSClasses.NetworkItem, outgoing:bool) -> ItemDisplayInfo:
	var item_owner: int = item.player if outgoing else ArchipelagoMod.instance.player_id
	var my_item: bool = item_owner == ArchipelagoMod.instance.player_id
	
	var slot: APWSClasses.NetworkSlot = slot_info[item_owner]	
	var player_name: String = slot.name
	var game: String = slot.game
	var item_name: String = item_id_to_name_by_game[game][item.item]
	var item_display_info:ItemDisplayInfo = ItemDisplayInfo.new()
	if outgoing:
		# The player shouldn't see their own name in the popup
		item_display_info.player_name = player_name
	item_display_info.item_name = item_name
	item_display_info.colour = item_colour_from_scout(item)
	item_display_info.icon = get_sprite_override(item.item if my_item else -1)
	return item_display_info

func get_item_info_for_incoming(item:APWSClasses.NetworkItem) -> ItemDisplayInfo:
	return _get_item_info_for(item, false)

func get_item_info_for_outgoing(item:APWSClasses.NetworkItem) -> ItemDisplayInfo:
	return _get_item_info_for(item, true)

func get_item_info_at(location:int) -> ItemDisplayInfo:
	var scout: APWSClasses.NetworkItem = scouts[location]
	return get_item_info_for_outgoing(scout)

func have_moon_pieces(at_least: int) -> bool:
	return _save.moon_fragments >= at_least

## Works for unique items stored in _save.items
func have_item(ap_item_name:String) -> bool:
	var item_id: int = item_name_to_id_by_game["MONOMOON"][ap_item_name]
	return item_id in _save.items

## Works for items stored in _save.items
func have_items(ap_item_name:String, at_least: int) -> bool:
	var item_id: int = item_name_to_id_by_game["MONOMOON"][ap_item_name]
	return _save.items.get(item_id, 0) >= at_least
	
func has_checked_location(location_id:int) -> bool:
	return location_id in _save.locations

func check_location_with_popup(location_id: int) -> void:
	var is_new: bool = not has_checked_location(location_id)
	ArchipelagoMod.instance.ap_location_collected.emit(location_id)
	if is_new:
		## TODO: fuse this logic with the received item queue instead of separately
		# defer item item send popup if busy
		while not GameGlobals.player.enable_input \
			or not GameGlobals.inventory.allow_to_open \
			or GameGlobals.inventory.wants_to_show \
			or GameGlobals.player.is_picking_up_item \
			or GameGlobals.inventory.visible \
			or GameGlobals.showing_pause_menu \
			or GameGlobals.player.is_looking_up:
				await get_tree().process_frame
		try_show_popup_for_location(location_id)

func try_show_popup_for_location(location_id: int) -> void:
	var scout: APWSClasses.NetworkItem = scouts.get(location_id)
	if not scout:
		return
	if scout.player == ArchipelagoMod.instance.player_id:
		# If it's a local item, a popup will be created when receiving that item from the server
		return
	
	var info: ArchipelagoManager.ItemDisplayInfo = get_item_info_at(location_id)
	show_popup_for_item(info)

## NOTE: to handle moonscript_only option
static func format_text(text: String) -> String:
	var use_moonscript: bool = instance.slot_data.get("moon_script_only", false)
	
	if use_moonscript:
		text = text.to_upper().replace("[", "[lb]")  # escapes "["
		
		var re :RegEx = RegEx.create_from_string("[^A-Z0-9\\s]+")
		text = re.sub(text, "[font_size=16]$0[/font_size]", true)
	else:
		text = text.replace("[", "[lb]")
	
	return text

func show_popup_for_item(info: ArchipelagoManager.ItemDisplayInfo) -> void:
	var temp: CollectableAP = CollectableAP.create_new(-1, -1)
	temp.type = ArchipelagoMod.AP_COLLECTABLE_TYPE
	temp.icon = info.icon
	temp.queue_free()
	
	var popup: ItemCollectedPopup = load(GameGlobals.inventory.new_item_popup).instantiate()
	GameGlobals.inventory.get_parent().add_child(popup)
	popup.get_node('Instruction').visible = false
	
	var use_moonscript: bool = slot_data.get("moon_script_only", false)
	var font: Font = FONT_MOONSCRIPT if use_moonscript else FONT_MONOGRAM
	var font_size:int = 8 if use_moonscript else 16
	
	var item_colour: Color = info.colour
	var name_text: String = "%s's" % info.player_name if info.player_name else ""
	var item_text: String = info.item_name
	
	item_text = format_text(item_text)
	name_text = format_text(name_text)
		
	var text: String = "%s [color=#%s]%s[/color]" % [
		name_text,
		item_colour.to_html(false), 
		item_text
	]
	
	var ap_label: RichTextLabel = RichTextLabel.new()
	ap_label.bbcode_enabled = true
	ap_label.fit_content = true
	ap_label.scroll_active = false
	ap_label.text = text
	ap_label.add_theme_font_override("normal_font", font)
	ap_label.add_theme_font_size_override("normal_font_size", font_size)
	ap_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ap_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var offset_x:int = 65
	var offset_y:int = 7
	ap_label.position.x = -offset_x
	ap_label.position.y = offset_y
	ap_label.size.x = offset_x * 2
	# Animate arrival
	ap_label.modulate = Color(0,0,0,0)
	var start_fade: float = 0.4333
	var end_fade: float = 0.9667
	popup.add_child(ap_label)
	ap_label.create_tween().tween_property(ap_label, "modulate", Color.WHITE, end_fade - start_fade).set_delay(start_fade)
	
	temp.display_name = 'ITEM '
	popup.show_popup(temp)
	SoundBus.item_collect.play()
	
	while is_instance_valid(popup) and not popup.is_queued_for_deletion():
		await get_tree().create_timer(1/30.0).timeout

func reset() -> void:
	_setup_complete = false
	_is_processing_item = false
	ap_collectible_by_location_id.clear()
	statue_by_location_id.clear()
	dragon_by_location_id.clear()
	checkpoint_by_location_id.clear()
	scouts.clear()
	if is_instance_valid(traps):
		traps.queue_free()
	_cached_orb_count = {3000: 0, 3100: 0, 3200: 0, 3300: 0}
	_cached_moon_fragment_count = 0
	_cached_golden_quill_count = 0
	_cached_items.clear()
	_item_queue.clear()
	_interactables.clear()
	_swinging_hammers.clear()

func _process(_delta: float) -> void:
	if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_COMPLETE: return
	if GameGlobals.player == null: return
	if GameGlobals.moon == null: return
	if GameGlobals.inventory == null: return
	if not _setup_complete: return
	if _is_processing_item: return
	if GameGlobals.player.is_rolling: return
	if not GameGlobals.player.is_on_floor(): return
	if GameGlobals.moon.is_held_but_not_forced: return
	if GameGlobals.inventory.visible: return
	if GameGlobals.player.is_looking_up: return
	if not GameGlobals.player.is_alive: return
	await _process_item_queue()
	_is_processing_item = false

func _physics_process(_delta: float) -> void:
	if not _setup_complete or not is_instance_valid(GameGlobals.player):
		return
	if GameGlobals.player.is_rolling and not has_unlocked_roll():
		GameGlobals.player.stop_sliding()
	
	if self.slot_data['progressive_roll']:
		if GameGlobals.player._did_roll_bump and not has_unlocked_roll_bonk():
			GameGlobals.player.velocity = Vector2.ZERO
			GameGlobals.player.stop_sliding()
