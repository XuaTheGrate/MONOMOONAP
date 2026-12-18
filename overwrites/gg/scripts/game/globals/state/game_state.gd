@tool
extends "res://gg/scripts/game/globals/state/game_state.gd"

func save(game_state: ConfigFile) -> void:
	super(game_state)
	ModLoaderLog.debug("GameState save override", ArchipelagoMod.LOG_NAME)
	game_state.set_value("ap", "seed", ArchipelagoMod.instance.ws.seed_name)
