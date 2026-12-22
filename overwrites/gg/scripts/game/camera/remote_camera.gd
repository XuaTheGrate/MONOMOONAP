extends "res://gg/scripts/game/camera/remote_camera.gd"


var OVERWRITE_TYPES_TO_SHOW: Array[Collectable.Type] = [(1 << 16)] as Array[Collectable.Type]

var position_of_skull_relic: Vector2

func _remove_location_from_conch(collectable: Collectable) -> void:
	if collectable.type not in OVERWRITE_TYPES_TO_SHOW: return
	var target: Vector2 = collectable.global_position + collectable.conch_offset
	collectable_positions.erase(target.round())
	if collectable is CollectableAP and collectable.location_id == 5000:
		collectable_positions.erase(position_of_skull_relic)
	

func _ready() -> void :
	GameSignals.register_knowledge_chamber_pillar.connect( func(pillar: KnowledgeChamberPillar) -> void :
		_pillars.append(pillar)
	)
	GameSignals.register_collectable.connect( func(collectable: Collectable) -> void :
		if collectable._collected: return
		if collectable.type not in OVERWRITE_TYPES_TO_SHOW: return
		var target: Vector2 = collectable.global_position + collectable.conch_offset
		collectable_positions.append(target.round())
		if collectable is CollectableAP and collectable.location_id == 5000:
			position_of_skull_relic = target.round()
	)

	ArchipelagoManager.instance.collectable_deleted.connect(func(collectable: Collectable) -> void :
		_remove_location_from_conch(collectable)
	)
	
	if GameGlobals.loading_state < GameSignals.LoadingState.LOADING_COMPLETE:
		await GameSignals.loading_complete

	GameSignals.collectable_collected.connect( func(collectable: Collectable) -> void :
		_remove_location_from_conch(collectable)
	)
	_is_loaded = true
