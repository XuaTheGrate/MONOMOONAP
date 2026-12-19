class_name Warnings
extends Node

var _label: RichTextLabel

func _ready() -> void:
	# For gui
	var layer:CanvasLayer = CanvasLayer.new()
	layer.layer = 200
	add_child(layer)
	
	var font: Font = ArchipelagoManager.FONT_MONOGRAM
	var font_size:int = 16
	
	_label = RichTextLabel.new()
	_label.bbcode_enabled = false
	_label.fit_content = true
	_label.scroll_active = false
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_label.add_theme_color_override("default_color", Color.RED)
	_label.add_theme_color_override("font_shadow_color", Color.BLACK)
	_label.add_theme_constant_override("shadow_offset_x", 1)
	_label.add_theme_constant_override("shadow_offset_y", 1)
	_label.add_theme_font_override("normal_font", font)
	_label.add_theme_font_size_override("normal_font_size", font_size)
	_label.position = Vector2(320 - 8, 8)
	_label.size.x = 320
	layer.add_child(_label)
	_label.text = ""

func _is_disconnected_in_game() -> bool:
	return ArchipelagoManager.instance.is_setup_complete() and not ArchipelagoMod.instance.ws.is_connected_to_ap()
	

func _process(_delta: float) -> void:
	_label.text = ""
	
	if _is_disconnected_in_game():
		_label.text += 'Disconnected from Archipelago\nQuit to Menu and reload to reconnect'
	
