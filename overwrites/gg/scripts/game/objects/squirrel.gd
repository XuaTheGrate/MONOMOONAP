@tool
class_name SquirrelAP
extends "res://gg/scripts/game/objects/squirrel.gd"


func _on_body_entered(body: Node2D) -> void :

	if acorn: return
	acorn = body as AcornAP
	interact_area.slot_in = acorn != null
	if not acorn: return
	_last_acorn = acorn

func _on_body_exited(body: Node2D) -> void :
	if state == States.HOLDING or state == States.THROWING: return
	var exiting_acorn: AcornAP = body as AcornAP
	if exiting_acorn == null or exiting_acorn != acorn: return
	
	if state == States.PULLING:
		arm_end_points.global_position = arm_end_points.global_position.lerp(_arm_ends_retracted_position, 0.7)
		acorn_snatched_by_moon.play()
	acorn.pull_released()
	acorn = null
	interact_area.slot_in = acorn != null
	state = States.RETRACTING
	_retracting_speed = retracting_speed

func _can_reach_for_acorn() -> bool:
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_items("Progressive Acorns+Squirrels", 2):
		return false
	return super()

func _process(delta:float) -> void :
	
	super(delta)
	if ArchipelagoManager.instance.is_shuffle_mechanisms() and not ArchipelagoManager.instance.have_items("Progressive Acorns+Squirrels", 2):
		if acorn and state == States.HOLDING:
			_drop_held_acorn()
		'''animation_player.clear_queue()
		match state:
			States.REACHING, States.PULLING:
				if state == States.PULLING:
					acorn.pull_released()
				state = States.RETRACTING
				_retracting_speed = retracting_speed
			States.HOLDING:
				_drop_held_acorn()
			States.THROWING:
				_drop_held_acorn()
				state = States.RETRACTING
				_retracting_speed = retracting_speed
		'''
