extends "res://gg/scripts/game/objects/magic_grid.gd"


func _mark_solved() -> void :
	solved.emit()
	if not ArchipelagoManager.instance.is_shuffle_mechanisms():
		GameSignals.magic_grid_solved.emit(color)
	is_solved = true
	_start_active_loop_if_first()
	GG.safe_disconnect(GameSignals.debug_skip, _on_debug_skip)
	if ArchipelagoManager.instance.is_shuffle_mechanisms():
		ArchipelagoManager.instance.check_location_with_popup(ArchipelagoManager.CRYSTAL_LOCATION_ID[color])

const COLOR_NAMES: Dictionary[GameGlobals.AlternatingTilesColor, String] = {
	GameGlobals.AlternatingTilesColor.GREEN: 'Green',
	GameGlobals.AlternatingTilesColor.BLUE: 'Blue',
	GameGlobals.AlternatingTilesColor.YELLOW: 'Yellow'
}

func _ready() -> void :
	# <vanilla>
	_room_index = GameGlobals.get_room_index(global_position)
	GameSignals.entered_new_room.connect(_on_entered_new_room)
	if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_STARTED:
		await GameSignals.loading_started
	var index: Vector2i = Vector2i.ZERO
	for child: Node in buttons_container.get_children():
		var button: Interactable = child as Interactable
		if not button: continue


		if index.y == 0:
			buttons.append([button])
			initial_frame.append([button.frame])
		else:
			buttons[index.x].append(button)
			initial_frame[index.x].append(button.frame)
		button.interacted.connect(_on_pressed_button.bind(index))
		index.x += 1
		if index.x == dimensions.x:
			index.x = 0
			index.y += 1
	_register_in_map()
# </vanilla>
	
	
	if (color in GameState.active_colors and not ArchipelagoManager.instance.is_shuffle_mechanisms()) \
		or ArchipelagoManager.instance.has_checked_location(ArchipelagoManager.CRYSTAL_LOCATION_ID[color]):
	
		# <vanilla>
		is_solved = true

		_claim_active_loop()
		pipe.modulate.a = 1.0
		for pressure_plate: PressurePlate in pressure_plates:
			pressure_plate.lock()
		for x: int in range(dimensions.x):
			for y: int in range(dimensions.y):
				buttons[x][y].set_hidden()
		return
	pipe.modulate.a = 0.0
	turn_off()
	GG.safe_connect(GameSignals.debug_skip, _on_debug_skip)
	# </vanilla>
