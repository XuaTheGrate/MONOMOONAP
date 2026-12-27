extends "res://mods-unpacked/MayaXTG-Archipelago/scripts/tracker/item_tracker_tooltip_area.gd"

@export var roll_sprite_default: Texture2D
@export var roll_sprite_bonk: Texture2D
@export var roll_sprite_smash: Texture2D

var _count: int = 0

func _ready() -> void:
	super()
	if ArchipelagoManager.instance.slot_data.get("progressive_roll", false):
		name_default = "Ability: Progressive Roll"
		name_moonscript = "ABILITYPROGRESSIVEROLL"
	else:
		name_default = "Ability: Roll"
		name_moonscript = "ABILITYROLL"
	_count = ArchipelagoManager.instance._save.items.get(12003, 0)
	update_count()

func _on_ap_item_received(item: APWSClasses.NetworkItem) -> void:
	if item.item == 12002:
		super(item)
		return
	if item.item == 12003:
		_count += 1
		update_count()

func update_count() -> void:
	if _count >= 1:
		self_modulate = MODULATE_OBTAINED
		material.set_shader_parameter("enabled", false)
	match _count:
		1: texture = roll_sprite_default
		2: texture = roll_sprite_bonk
		3: texture = roll_sprite_smash
