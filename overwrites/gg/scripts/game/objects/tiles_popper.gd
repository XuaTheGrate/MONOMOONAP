extends "res://gg/scripts/game/objects/tiles_popper.gd"

func start_popping(pos: Vector2, velocity: Vector2) -> void:
	var p: MovementController = GameGlobals.player
	if p.is_rolling and p._did_roll_bump and not ArchipelagoMod.instance.manager.has_unlocked_roll_smash():
		return
	super(pos, velocity)
