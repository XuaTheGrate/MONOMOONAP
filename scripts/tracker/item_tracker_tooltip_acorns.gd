extends "res://mods-unpacked/MayaXTG-Archipelago/scripts/tracker/item_tracker_tooltip_area.gd"

@export var no_squirrel: Texture2D
@export var squirrel: Texture2D

var _count: int = 0

func _ready() -> void:
	super()
	_count = ArchipelagoManager.instance._save.items.get(item_id, 0)
	update_count()

func _on_ap_item_received(item: APWSClasses.NetworkItem) -> void:
	super(item)
	if item.item != item_id: return
	_count += 1
	update_count()

func update_count() -> void:
	texture = squirrel if _count == 2 else no_squirrel
