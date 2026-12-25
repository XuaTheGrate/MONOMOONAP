extends "res://gg/scripts/game/limbo/moon_limbo.gd"


func _entered_limbo() -> void :
	await super()
	ModLoaderLog.debug("Detected entering Moon Limbo", ArchipelagoMod.LOG_NAME)
	if GameState.DoorType.KING_MARKER not in GameState.open_doors and _was_in_limbo:
		ModLoaderLog.debug("Detected Moon Fixed", ArchipelagoMod.LOG_NAME)
		ArchipelagoManager.instance.ap_goal_reached.emit(ArchipelagoManager.Goal.FIX_MOON)

func _on_reached_ghost() -> void:
	GameGlobals.player.enable_input = false
	GameGlobals.inventory.allow_to_open = false
	
	# This is the "Fix Moon Reward" location, don't send if the goal is Fix Moon
	if not ArchipelagoManager.instance.is_goal_fix_moon():
		ArchipelagoManager.instance.check_location_with_popup(7003)
	
	# Setting KING_MARKER was done when receiving the crown emblem, which stops
	# the player from reaching Fix Moon. So we call it here instead.
	GG.append_if_unique(GameState.open_doors, GameState.DoorType.KING_MARKER)

	#<vanilla>
	royal_ghost.play_animation0()
	GameGlobals.player.stop_to_look_up()
	GameGlobals.player.is_flipped = false
	await royal_ghost.animator.animation_finished
	await _teleport_out_of_limbo(false, Color.WHITE)
	var timer: SceneTreeTimer = GameGlobals.player.get_tree().create_timer(delay_before_opening_book, false)
	await GameGlobals.player.stop_looking_up()
	GameGlobals.player.enable_input = false
	GameGlobals.player.look_target = GameGlobals.moon
	GameGlobals.inventory.allow_to_open = false
	if timer.time_left > 0.0:
		await timer.timeout

	GameGlobals.player.enable_input = true
	GameGlobals.inventory.allow_to_open = true
	## Removed
	# GameGlobals.inventory.book.mesh_book._current_index = -1
	# GameSignals.show_inventory.emit()
	# if GameGlobals.inventory.last_item != Collectable.Type.BOOK:
	#	GameGlobals.inventory.show_tab(Collectable.Type.BOOK)
	queue_free()
	#</vanilla>
