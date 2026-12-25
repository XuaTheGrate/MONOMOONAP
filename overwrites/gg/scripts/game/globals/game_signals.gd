extends "res://gg/scripts/game/globals/game_signals.gd"

func _ready() -> void :
	# <vanilla>
	loading_started.connect( func() -> void :
		GG.logt(GG.LogTag.LoadingSetup, "Loading: LOADING_STARTED")
		GameGlobals.loading_state = LoadingState.LOADING_STARTED
	)
	initialize_objects.connect( func() -> void :
		GG.logt(GG.LogTag.LoadingSetup, "Loading: INITIALIZE_OBJECTS")
		GameGlobals.loading_state = LoadingState.INITIALIZE_OBJECTS
	)
	create_objects.connect( func() -> void :
		GG.logt(GG.LogTag.LoadingSetup, "Loading: CREATE_OBJECTS")
		GameGlobals.loading_state = LoadingState.CREATE_OBJECTS
	)
	prepare_game.connect( func() -> void :
		GG.logt(GG.LogTag.LoadingSetup, "Loading: PREPARE_GAME")
		GameGlobals.loading_state = LoadingState.PREPARE_GAME
	)
	loading_complete.connect( func() -> void :
		GG.logt(GG.LogTag.LoadingSetup, "Loading: LOADING_COMPLETE")
		GameGlobals.loading_state = LoadingState.LOADING_COMPLETE
	)
	showing_game.connect( func() -> void :
		GG.logt(GG.LogTag.LoadingSetup, "Loading: GAME_SHOWN")
		GameGlobals.loading_state = LoadingState.GAME_SHOWN
	)

	toggle_alternating_tiles.connect( func() -> void :
		if not GameState.active_colors: return
		# </vanilla>
		var new_color: GameGlobals.AlternatingTilesColor = GameState.alternating_tiles_color
		for i: int in range(4):
			match new_color:
				GameGlobals.AlternatingTilesColor.GREEN:
					new_color = GameGlobals.AlternatingTilesColor.YELLOW
				GameGlobals.AlternatingTilesColor.BLUE:
					new_color = GameGlobals.AlternatingTilesColor.GREEN
				GameGlobals.AlternatingTilesColor.YELLOW:
					if len(GameState.active_colors) > 1:
						new_color = GameGlobals.AlternatingTilesColor.BLUE
					else:
						new_color = GameGlobals.AlternatingTilesColor.NONE
				GameGlobals.AlternatingTilesColor.NONE:
					new_color = GameGlobals.AlternatingTilesColor.BLUE

			# <vanilla>
			if new_color in GameState.active_colors or new_color == GameGlobals.AlternatingTilesColor.NONE:
				GameState.alternating_tiles_color = new_color
				return
	)
	
	magic_grid_solved.connect( func(color: GameGlobals.AlternatingTilesColor) -> void :
		GG.logt(GG.LogTag.Gameplay, "Magic Grid", GameGlobals.AlternatingTilesColor.find_key(color))
		if color in GameState.active_colors: return
		GameState.active_colors.append(color)
		if GameState.alternating_tiles_color == GameGlobals.AlternatingTilesColor.NONE:
			GameState.alternating_tiles_color = color
	)
	helped_dragon.connect( func(element: GameGlobals.Element) -> void :
		if element in GameState.helped_dragons: return
		GameState.helped_dragons.append(element)
	)

	door_opened.connect( func(door_type: GameState.DoorType) -> void :
		GG.logt(GG.LogTag.Gameplay, "Opened", GameState.DoorType.find_key(door_type))
	)
	collectable_collected.connect( func(collectable: Collectable) -> void :
		GG.logt(GG.LogTag.Gameplay, "Collected", collectable.name)
	)
	constellation_completed_correctly.connect( func(constellation: ConstellationManager) -> void :
		GG.logt(GG.LogTag.Gameplay, "Constellation", GameGlobals.AncientType.find_key(constellation.ancient))
	)
	# </vanilla>
