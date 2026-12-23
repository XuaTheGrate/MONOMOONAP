extends "res://gg/scripts/game/objects/thorn_tile.gd"

# This broke: if area is not Moon
# so let's try this way instead
func _is_this_the_moon(area: Area2D) -> bool:
	return area == GameGlobals.moon
	

func _on_area_2d_area_entered(area: Area2D) -> void :
	if not _is_this_the_moon(area):
		return
	is_moon_inside = true
	set_process(true)

func _on_area_2d_area_exited(area: Area2D) -> void :
	if not _is_this_the_moon(area):
		return
	is_moon_inside = false
	set_process(false)
