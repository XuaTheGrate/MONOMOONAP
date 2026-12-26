extends Sprite2D

func _ready() -> void:
	var moon_script: bool = ArchipelagoManager.instance.slot_data.get("moon_script_only", false)
	$TooltipDefault.visible = not moon_script
	$TooltipMoonscript.visible = moon_script
	$EggCracks/LabelDefault.visible = not moon_script
	$EggCracks/LabelMoonscript.visible = moon_script
