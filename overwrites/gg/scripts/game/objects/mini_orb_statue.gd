extends "res://gg/scripts/game/objects/mini_orb_statue.gd"

const LOCATIONS:Dictionary[int, int] = {
	0: 8000,
	1: 8002,
	2: 8001
}

func _ready() -> void:
	ArchipelagoManager.instance.statue_by_location_id[LOCATIONS[id]] = self

	_is_on = LOCATIONS[id] not in ArchipelagoMod.instance.manager._save.locations

	_room_index = GameGlobals.get_room_index(global_position)
	animation_player.play(&"on" if _is_on else &"off")
	if not _is_on:

		player_interact_area._was_interacted = true
		for node: Node in disable_when_off:
			GG.set_disabled_and_hide(node)
		if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_COMPLETE:
			await GameSignals.loading_complete
		GameGlobals.inventory.compass.hide_arm_for_room(_room_index)
		return

	_update_is_interactable()
	orb_marker_slot.slotted.connect(_update_is_interactable)
	orb_marker_slot.unslotted.connect(_update_is_interactable)
	if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_STARTED:
		await GameSignals.loading_started
	GG.safe_connect(GameSignals.entered_new_room, _on_entered_new_room)
	_on_entered_new_room(_room_index)

func disable() -> void:
	# Disable statue
	_is_on = false
	player_interact_area._was_interacted = true
	animation_player.play(&"off")
	for node: Node in disable_when_off:
		GG.set_disabled_and_hide(node)
	GG.safe_disconnect(GameSignals.entered_new_room, _on_entered_new_room)
	
	# Remove hand from seeker
	GameGlobals.inventory.compass.hide_arm_for_room(_room_index)
	

func _on_player_interact_area_interacted() -> void :
	if not _is_on: return
	interact_sfx.play()

	## NOTE: AP hook
	ArchipelagoManager.instance.check_location_with_popup(LOCATIONS[id])

	disable()

func ap_apply_vanilla_interact(idx:int) -> void:
	interact_music.play(Callable(), SoundBus.MUSIC_BUS)

	GameGlobals.inventory.allow_to_open = false
	GameGlobals.player.enable_input = false
	GameSignals.music_fade_out.emit()
	ScreenFader.hide_game(Color.WHITE, fade_out_duration)
	await ScreenFader.game_hidden
	GameGlobals.moon.force_hidden = true

	var scene: PackedScene
	if ResourceLoader.load_threaded_get_status(interact_scene) in [ResourceLoader.THREAD_LOAD_LOADED, ResourceLoader.THREAD_LOAD_IN_PROGRESS]:
		scene = ResourceLoader.load_threaded_get(interact_scene)
	else:
		scene = load(interact_scene)
	var scene_node: AnimationActions = scene.instantiate()
	GameGlobals.current_region.add_child(scene_node)
	scene_node.global_position = GameGlobals.get_position_in_room(Vector2.ZERO, GameGlobals.room_index)

	scene_node.play_animation(idx)
	
	ScreenFader.show_game(fade_in_cutscene_duration)

	await scene_node.animator.animation_finished


	ScreenFader.hide_game(Color.WHITE, fade_out_cutscene_duration)
	await ScreenFader.game_hidden
	GameGlobals.moon.force_hidden = false
	scene_node.queue_free()

	ScreenFader.show_game(fade_in_duration)
	await ScreenFader.game_shown

	GameSignals.music_fade_in.emit()
	GameGlobals.player.enable_input = true
	GameGlobals.inventory.allow_to_open = true
