@tool
extends "res://gg/scripts/game/objects/checkpoint.gd"

func activate(force: bool = false) -> void :
	## <vanilla>
	if Engine.is_editor_hint(): return
	if not force and not interactable_arrow.visible: return
	var is_first_time: bool = not was_activated
	is_active = true
	was_activated = true

	interactable_arrow.allow_to_show = false
	if interact_action.triggered.is_connected(activate):
		interact_action.triggered.disconnect(activate)
	var should_save: bool = GameState.should_save_in_checkpoint(id)
	GameSignals.checkpoint_triggered.emit(self)

	if not should_save: return

	if is_first_time:
		animation_player.play(&"active_start")
		animation_player.queue(&"active")
		SoundBus.checkpoint_new.play()
		## </vanilla>
		ArchipelagoMod.instance.ap_location_collected.emit(ArchipelagoManager.CHECKPOINT_LOCATIONS[id])
		CollectableAP.show_popup_for_location(ArchipelagoManager.CHECKPOINT_LOCATIONS[id])
		## <vanilla>
	else:
		animation_player.play(&"active")
		SoundBus.checkpoint_set_again.play()
		play_particles()
	_did_leave_area = false
	## </vanilla>	
