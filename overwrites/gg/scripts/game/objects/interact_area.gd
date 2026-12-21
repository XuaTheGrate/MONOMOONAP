extends "res://gg/scripts/game/objects/interact_area.gd"

const LOCATIONS: Dictionary[GameState.DoorType, int] = {
	GameState.DoorType.TORCHES_SWITCH: 8003
}
const ITEMS: Dictionary[int, GameState.DoorType] = {
	8003: GameState.DoorType.TORCHES_SWITCH
}


func _ready() -> void :
	if remember_interacted not in LOCATIONS:
		super()
		return
	
	if Engine.is_editor_hint(): return
	GG.safe_connect(body_entered, _on_body_entered)
	GG.safe_connect(body_exited, _on_body_exited)
	if remember_interacted == GameState.DoorType.NONE: return
	var item_id: int = ITEMS.find_key(remember_interacted)
	if item_id not in ArchipelagoMod.instance.manager._save.items:
		GG.safe_connect(GameSignals.door_opened, _on_door_opened)
		return
	if _was_interacted: return
	if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_COMPLETE:
		await GameSignals.loading_complete
		if _was_interacted: return
	interacted.emit() ## NOTE: as opposed to vanilla's _interact() which checks the location

## Can be called by ap_manager on receiving an ap item
func _on_door_opened(door: GameState.DoorType) -> void:
	if remember_interacted not in LOCATIONS:
		super(door)
		return
	if door == remember_interacted:
		interacted.emit()

func _interact() -> void :
	if remember_interacted in LOCATIONS:
		## NOTE: AP hook
		_was_interacted = true
		GG.safe_disconnect(GameGlobals.player.input_model.interact_action.triggered, _on_interact_pressed)
		ArchipelagoManager.instance.check_location_with_popup(LOCATIONS[remember_interacted])
		return
	
	## Vanilla
	_was_interacted = true
	GG.safe_disconnect(GameGlobals.player.input_model.interact_action.triggered, _on_interact_pressed)
	GG.safe_disconnect(GameSignals.door_opened, _on_door_opened)
	interacted.emit()
	if remember_interacted != GameState.DoorType.NONE:
		GG.append_if_unique(GameState.open_doors, remember_interacted)
		GameSignals.door_opened.emit(remember_interacted)
		
