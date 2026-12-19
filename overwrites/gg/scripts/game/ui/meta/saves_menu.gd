@tool
extends "res://gg/scripts/game/ui/meta/saves_menu.gd"

const MESSAGE_NO_SEED: String = "WARNING: Detected save file has no saved seed. You may be loading a save file from an older version, or a vanilla save file."
const MESSAGE_SEED_MISMATCH: String = "WARNING: Save file seed does not match Archipelago's seed. You may be loading the wrong save file. If not, something may have gone wrong, and this should be reported in the Archipelago thread."

var _main_menu: MainMenu:
	get:
		var p: Node = get_parent()
		while p and p.name != &"MainMenu":
			p = p.get_parent()
		return p

func _on_save_slot_clicked(slot_number: int) -> void:
	var file: ConfigFile = slot_states[slot_number - 1]
	
	if file.get_sections().is_empty(): # new game
		ModLoaderLog.debug("SavesMenu: sections is empty, new game?", ArchipelagoMod.LOG_NAME)
		return super(slot_number)
	
	var apseed: String = file.get_value("ap", "seed", "")
	if apseed == "":
		ModLoaderLog.debug("SavesMenu: ap seed was blank?", ArchipelagoMod.LOG_NAME)
		_main_menu.custom_message_popup.show_message(MESSAGE_NO_SEED)
		var b: bool = await _main_menu.custom_message_popup.button_pressed
		if not b: return
	elif apseed != ArchipelagoMod.instance.ws.seed_name:
		ModLoaderLog.debug("SavesMenu: ap seed did not match", ArchipelagoMod.LOG_NAME)
		_main_menu.custom_message_popup.show_message(MESSAGE_SEED_MISMATCH)
		var b: bool = await _main_menu.custom_message_popup.button_pressed
		if not b: return
	super(slot_number)

func load_save_file(game_state: ConfigFile) -> void:
	var is_new_game: bool = game_state.get_sections().is_empty()
	super(game_state)
	if is_new_game:
		ModLoaderLog.debug("SavesMenu: new game? load_save_file", ArchipelagoMod.LOG_NAME)
	else:
		ModLoaderLog.debug("SavesMenu: Load game (%s)" % game_state.get_value("ap", "seed", "NULL"), ArchipelagoMod.LOG_NAME)
	game_state.set_value("ap", "seed", ArchipelagoMod.instance.ws.seed_name)
