extends Node

func _init() -> void:
	var r: Resource
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/ui/meta/main_menu.gd")
	r.take_over_path("res://gg/scripts/game/ui/meta/main_menu.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/conversation/ancient_conversation.gd")
	r.take_over_path("res://gg/scripts/game/conversation/ancient_conversation.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/ui/inventory.gd")
	r.take_over_path("res://gg/scripts/game/ui/inventory.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/limbo/moon_limbo.gd")
	r.take_over_path("res://gg/scripts/game/limbo/moon_limbo.gd")
				 
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/ui/book_front_cover.gd")
	r.take_over_path("res://gg/scripts/game/ui/book_front_cover.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/dragons/earth_dragon.gd")
	r.take_over_path("res://gg/scripts/game/dragons/earth_dragon.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/dragons/sky_dragon.gd")
	r.take_over_path("res://gg/scripts/game/dragons/sky_dragon.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/dragons/water_dragon.gd")
	r.take_over_path("res://gg/scripts/game/dragons/water_dragon.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/limbo/true_ending_limbo.gd")
	r.take_over_path("res://gg/scripts/game/limbo/true_ending_limbo.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/trophies_statue.gd")
	r.take_over_path("res://gg/scripts/game/objects/trophies_statue.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/camera/remote_camera.gd")
	r.take_over_path("res://gg/scripts/game/camera/remote_camera.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/map/map.gd")
	r.take_over_path("res://gg/scripts/game/map/map.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/compass/compass.gd")
	r.take_over_path("res://gg/scripts/game/compass/compass.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/telescope.gd")
	r.take_over_path("res://gg/scripts/game/objects/telescope.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/dragons/end_room.gd")
	r.take_over_path("res://gg/scripts/game/dragons/end_room.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/replace_skull_with_trophy.gd")
	r.take_over_path("res://gg/scripts/game/objects/replace_skull_with_trophy.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/relic_slot_machine.gd")
	r.take_over_path("res://gg/scripts/game/objects/relic_slot_machine.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/dragons/sky_shrine.gd")
	r.take_over_path("res://gg/scripts/game/dragons/sky_shrine.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/interact_area.gd")
	r.take_over_path("res://gg/scripts/game/objects/interact_area.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/mini_orb_statue.gd")
	r.take_over_path("res://gg/scripts/game/objects/mini_orb_statue.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/checkpoint.gd")
	r.take_over_path("res://gg/scripts/game/objects/checkpoint.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/player/sleep_timer.gd")
	r.take_over_path("res://gg/scripts/game/player/sleep_timer.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/tiles_popper.gd")
	r.take_over_path("res://gg/scripts/game/objects/tiles_popper.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/player/moon.gd")
	r.take_over_path("res://gg/scripts/game/player/moon.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scenes/game/ui/pause_menu.tscn")
	r.take_over_path("res://gg/scenes/game/ui/pause_menu.tscn")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/shrine/shrine_floor_door.gd")
	r.take_over_path("res://gg/scripts/game/objects/shrine/shrine_floor_door.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scenes/meta/saves_menu.tscn")
	r.take_over_path("res://gg/scenes/meta/saves_menu.tscn")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scenes/meta/main_menu.tscn")
	r.take_over_path("res://gg/scenes/meta/main_menu.tscn")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/globals/state/game_state.gd")
	r.take_over_path("res://gg/scripts/game/globals/state/game_state.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/thorn_tile.gd")
	r.take_over_path("res://gg/scripts/game/objects/thorn_tile.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/magic_grid.gd")
	r.take_over_path("res://gg/scripts/game/objects/magic_grid.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/globals/game_signals.gd")
	r.take_over_path("res://gg/scripts/game/globals/game_signals.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/lift.gd")
	r.take_over_path("res://gg/scripts/game/objects/lift.gd")
	
	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/creatures/bouncy_flower.gd")
	r.take_over_path("res://gg/scripts/game/creatures/bouncy_flower.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/acorn.gd")
	r.take_over_path("res://gg/scripts/game/objects/acorn.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/squirrel.gd")
	r.take_over_path("res://gg/scripts/game/objects/squirrel.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/repel_stone.gd")
	r.take_over_path("res://gg/scripts/game/objects/repel_stone.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/objects/moonlight_platform.gd")
	r.take_over_path("res://gg/scripts/game/objects/moonlight_platform.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/player/alternating_blocks_mech.gd")
	r.take_over_path("res://gg/scripts/game/player/alternating_blocks_mech.gd")

	r = preload("res://mods-unpacked/MayaXTG-Archipelago/overwrites/gg/scripts/game/ui/illustrations/chest_repel_stone_page.gd")
	r.take_over_path("res://gg/scripts/game/ui/illustrations/chest_repel_stone_page.gd")
