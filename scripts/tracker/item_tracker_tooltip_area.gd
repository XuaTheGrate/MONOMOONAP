extends Sprite2D

const MODULATE_UNOBTAINED: Color = Color(0.23, 0.23, 0.23, 1.0)
const MODULATE_OBTAINED: Color = Color.WHITE

@export var name_default: String
@export var name_moonscript: String
@export var item_id: int
@export var option_visibility: String

var tooltip_default: Label:
	get:
		var parent: Node2D = get_parent()
		while parent.name != &"CoverInside":
			parent = parent.get_parent()
		return parent.get_node("TooltipDefault")

var tooltip_moonscript: Label:
	get:
		var parent: Node2D = get_parent()
		while parent.name != &"CoverInside":
			parent = parent.get_parent()
		return parent.get_node("TooltipMoonscript")

func _init() -> void:
	ArchipelagoMod.instance.ap_item_received.connect(_on_ap_item_received)

func _ready() -> void:
	if option_visibility != "" and not ArchipelagoManager.instance.slot_data.get(option_visibility, false):
		visible = false
		return
	
	$Area2D.mouse_entered.connect(_on_mouse_entered)
	#$Area2D.mouse_exited.connect(_on_mouse_exited)
	$Area2D.area_entered.connect(_on_area_entered)
	#$Area2D.area_exited.connect(_on_area_exited)
	
	if ArchipelagoManager.instance._save.items.get(item_id, 0) > 0:
		self_modulate = MODULATE_OBTAINED
		material.set_shader_parameter("enabled", false)

func _on_ap_item_received(item: APWSClasses.NetworkItem) -> void:
	if item.item != item_id: return
	self_modulate = MODULATE_OBTAINED
	material.set_shader_parameter("enabled", false)

func _on_area_entered(_area: Area2D) -> void:
	_on_mouse_entered()

func _on_area_exited(_area: Area2D) -> void:
	_on_mouse_exited()

func _on_mouse_entered() -> void:
	if tooltip_default != null:
		tooltip_default.text = name_default
	if tooltip_moonscript != null:
		tooltip_moonscript.text = name_moonscript

func _on_mouse_exited() -> void:
	if tooltip_default != null:
		tooltip_default.text = ""
	if tooltip_moonscript != null:
		tooltip_moonscript.text = ""
