extends "res://mods-unpacked/MayaXTG-Archipelago/scripts/tracker/item_tracker_tooltip_area.gd"

@export var texture_first: Texture2D
@export var texture_second: Texture2D
@export var texture_third: Texture2D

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
	match _count:
		1: texture = texture_first
		2: texture = texture_second
		3: texture = texture_third
	$LabelDefault.text = str(_count)
	$LabelMoonscript.text = str(_count)
