extends "res://mods-unpacked/MayaXTG-Archipelago/scripts/tracker/item_tracker_tooltip_area.gd"

@export var no_squirrel: Texture2D
@export var squirrel: Texture2D

@export var names_default: Array[String]
@export var names_moonscript: Array[String]
@export var item_ids: Array[int]
@export var options_visibility: Array[String]

var _count: int = 0

func _ready() -> void:
	var params_idx: int = 2
	if not ArchipelagoManager.instance.is_shuffle_creatures() and ArchipelagoManager.instance.is_shuffle_mechanisms():
		params_idx = 0
	elif ArchipelagoManager.instance.is_shuffle_creatures() and not ArchipelagoManager.instance.is_shuffle_mechanisms():
		params_idx = 1
	name_default = names_default[params_idx]
	name_moonscript = names_moonscript[params_idx]
	item_id = item_ids[params_idx]
	option_visibility = options_visibility[params_idx]
	
	
	super()
	_count = ArchipelagoManager.instance._save.items.get(item_id, 0)
	update_count()

func _on_ap_item_received(item: APWSClasses.NetworkItem) -> void:
	super(item)
	if item.item != item_id: return
	_count += 1
	update_count()

func update_count() -> void:
	if ArchipelagoManager.instance.is_shuffle_mechanisms():
		texture = squirrel if _count == 2 else no_squirrel
	else:
		texture = squirrel
