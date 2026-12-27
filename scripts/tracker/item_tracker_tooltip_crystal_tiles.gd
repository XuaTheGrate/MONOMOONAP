extends Node2D

const MODULATE_UNOBTAINED: Color = Color(0.23, 0.23, 0.23, 1.0)
const MODULATE_OBTAINED: Color = Color.WHITE

const ITEM_GREEN: int = 10007
const ITEM_BLUE: int = 10008
const ITEM_YELLOW: int = 10009
const ITEM_FULL: int = 10010

var tooltip_default: Label:
	get: return get_parent().get_node("TooltipDefault")

var tooltip_moonscript: Label:
	get: return get_parent().get_node("TooltipMoonscript")

func _init() -> void:
	ArchipelagoMod.instance.ap_item_received.connect(_on_ap_item_received)

func _ready() -> void:
	$Yellow/Area2D.mouse_entered.connect(func()->void:_on_mouse_entered("Yellow"))
	$Yellow/Area2D.area_entered.connect(func(_area:Area2D)->void:_on_mouse_entered("Yellow"))
	$Blue/Area2D.mouse_entered.connect(func()->void:_on_mouse_entered("Blue"))
	$Blue/Area2D.area_entered.connect(func(_area:Area2D)->void:_on_mouse_entered("Blue"))
	$Green/Area2D.mouse_entered.connect(func()->void:_on_mouse_entered("Green"))
	$Green/Area2D.area_entered.connect(func(_area:Area2D)->void:_on_mouse_entered("Green"))
	
	#$Yellow/Area2D.mouse_exited.connect(_on_mouse_exited)
	#$Yellow/Area2D.area_exited.connect(func(_area:Area2D)->void:_on_mouse_exited())
	#$Blue/Area2D.mouse_exited.connect(_on_mouse_exited)
	#$Blue/Area2D.area_exited.connect(func(_area:Area2D)->void:_on_mouse_exited())
	#$Green/Area2D.mouse_exited.connect(_on_mouse_exited)
	#$Green/Area2D.area_exited.connect(func(_area:Area2D)->void:_on_mouse_exited())
	
	var full: bool = ArchipelagoManager.instance._save.items.get(10010, 0) > 0
	if full or ArchipelagoManager.instance._save.items.get(10007, 0) > 0:
		$Green.self_modulate = MODULATE_OBTAINED
		$Green.material.set_shader_parameter("enabled", false)
	if full or ArchipelagoManager.instance._save.items.get(10008, 0) > 0:
		$Blue.self_modulate = MODULATE_OBTAINED
		$Blue.material.set_shader_parameter("enabled", false)
	if full or ArchipelagoManager.instance._save.items.get(10009, 0) > 0:
		$Yellow.self_modulate = MODULATE_OBTAINED
		$Yellow.material.set_shader_parameter("enabled", false)

func _on_ap_item_received(item: APWSClasses.NetworkItem) -> void:
	match item.item:
		ITEM_YELLOW:
			$Yellow.self_modulate = MODULATE_OBTAINED
			$Yellow.material.set_shader_parameter("enabled", false)
		ITEM_BLUE:
			$Blue.self_modulate = MODULATE_OBTAINED
			$Blue.material.set_shader_parameter("enabled", false)
		ITEM_GREEN:
			$Green.self_modulate = MODULATE_OBTAINED
			$Green.material.set_shader_parameter("enabled", false)
		ITEM_FULL:
			$Yellow.self_modulate = MODULATE_OBTAINED
			$Yellow.material.set_shader_parameter("enabled", false)
			$Blue.self_modulate = MODULATE_OBTAINED
			$Blue.material.set_shader_parameter("enabled", false)
			$Green.self_modulate = MODULATE_OBTAINED
			$Green.material.set_shader_parameter("enabled", false)

func _on_mouse_entered(which: String) -> void:
	if not ArchipelagoManager.instance.slot_data.get("split_crystal_tiles", false):
		tooltip_moonscript.text = "CRYSTALTILES"
		tooltip_default.text = "Crystal Tiles"
		return
	
	tooltip_moonscript.text = "%sCRYSTALTILES" % which.to_upper()
	tooltip_default.text = "%s Crystal Tiles" % which

func _on_mouse_exited() -> void:
	tooltip_moonscript.text = ""
	tooltip_default.text = ""
