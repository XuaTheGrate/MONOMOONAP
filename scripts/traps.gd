class_name TrapManager
extends Node

const DRUNK_DURATION: float = 10
var _drunk_time_left: float = 0

func trigger(trap:int) -> void:
	match trap:
		13000:
			# Drunk Moon
			_drunk_time_left += DRUNK_DURATION

func _process_drunk_moon(delta: float) -> void:
	if _drunk_time_left <= 0:
		return
	
	if not GameGlobals.is_world_in_focus or GameGlobals.showing_pause_menu:
		return

	_drunk_time_left -= delta
	if _drunk_time_left <= 0:
		GameGlobals.moon.moon_sensitivity_override = 0
		return
	
	var t: float = DRUNK_DURATION - _drunk_time_left
	var freq: float = 3.5
	var coeff: float = (sin(t * freq) + 1) / 2
	var override: float = lerpf(0.01, 10, coeff)
	GameGlobals.moon.moon_sensitivity_override = override

func _process(delta: float) -> void:
	_process_drunk_moon(delta)
	
