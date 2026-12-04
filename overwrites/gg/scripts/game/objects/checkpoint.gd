@tool
extends "res://gg/scripts/game/objects/checkpoint.gd"

const AP_TEXTURE: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/checkpointap2.png")
const AP_NORMAL: Texture2D = preload("res://mods-unpacked/MayaXTG-Archipelago/assets/checkpointap-normal.png")

# Shared material
static var _ap_material: ShaderMaterial
var _original_texture: Texture2D
var _original_material: Material

func _ready() -> void:
	await super()
	_original_texture = sprite.texture
	_original_material = sprite.material
	
	if ArchipelagoManager.instance.is_checkpoint_sanity():
		ArchipelagoManager.instance.checkpoint_by_location_id[CheckpointLocations.BY_GAME_ID[id]] = self
		if ArchipelagoManager.instance.has_checked_location(CheckpointLocations.BY_GAME_ID[id]):
			return
		_replace_with_ap_texture()

func _replace_with_ap_texture() -> void:
	if _ap_material == null:
		_ap_material = _original_material.duplicate()
		 #NOTE: Not AP_UNLIT, checkpoints do not use their unlit png
		_ap_material.set_shader_parameter(&"unlit_texture", AP_TEXTURE)
		_ap_material.set_shader_parameter(&"normalmap", AP_NORMAL)
	sprite.texture = AP_TEXTURE
	sprite.material = _ap_material

func restore_original_texture() -> void:
	sprite.texture = _original_texture
	sprite.material = _original_material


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
		if ArchipelagoManager.instance.is_checkpoint_sanity():
			ArchipelagoManager.instance.check_location_with_popup(CheckpointLocations.BY_GAME_ID[id])
		## <vanilla>
	else:
		animation_player.play(&"active")
		SoundBus.checkpoint_set_again.play()
		play_particles()
	_did_leave_area = false
	## </vanilla>	
