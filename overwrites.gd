extends Node

const PATH_ORIG: String = "res://%s"
const PATH_OVER: String = "res://mods-unpacked/MayaXTG-Archipelago/overwrites/%s"

var overwrites: Array = [
	"gg/scripts/game/ui/meta/main_menu.gd",
	"gg/scripts/game/conversation/ancient_conversation.gd",
	"gg/scripts/game/ui/inventory.gd",
	"gg/scripts/game/limbo/moon_limbo.gd",
	"gg/scripts/game/ui/book_front_cover.gd",
	"gg/scripts/game/dragons/earth_dragon.gd",
	"gg/scripts/game/dragons/sky_dragon.gd",
	"gg/scripts/game/dragons/water_dragon.gd",
	"gg/scripts/game/limbo/true_ending_limbo.gd",
	"gg/scripts/game/objects/trophies_statue.gd",
	"gg/scripts/game/camera/remote_camera.gd",
	"gg/scripts/game/map/map.gd",
	"gg/scripts/game/compass/compass.gd",
	"gg/scripts/game/objects/telescope.gd",
	"gg/scripts/game/dragons/end_room.gd",
	"gg/scripts/game/objects/replace_skull_with_trophy.gd",
	"gg/scripts/game/objects/relic_slot_machine.gd",
	"gg/scripts/game/dragons/sky_shrine.gd",
	"gg/scripts/game/objects/interact_area.gd",
	"gg/scripts/game/objects/mini_orb_statue.gd",
	"gg/scripts/game/objects/checkpoint.gd",
	"gg/scripts/game/player/sleep_timer.gd",
	"gg/scripts/game/objects/tiles_popper.gd",
	"gg/scripts/game/player/moon.gd",
	"gg/scenes/game/ui/pause_menu.tscn",
	"gg/scripts/game/objects/shrine/shrine_floor_door.gd",
	"gg/scenes/meta/saves_menu.tscn",
	"gg/scenes/meta/main_menu.tscn",
	"gg/scripts/game/globals/state/game_state.gd",
	"gg/scripts/game/objects/thorn_tile.gd",
	"gg/scripts/game/objects/magic_grid.gd",
	"gg/scripts/game/globals/game_signals.gd",
	"gg/scripts/game/objects/lift.gd",
	"gg/scripts/game/creatures/bouncy_flower.gd",
	"gg/scripts/game/objects/squirrel.gd",
	"gg/scripts/game/objects/acorn.gd",
	"gg/scripts/game/objects/repel_stone.gd",
	"gg/scripts/game/objects/moonlight_platform.gd",
	"gg/scripts/game/player/alternating_blocks_mech.gd",
	"gg/scripts/game/ui/illustrations/chest_repel_stone_page.gd"
]

func _init() -> void:
	for i: String in overwrites:
		var r: Resource = load(PATH_OVER % i)
		if r is GDScript:
			var err: Error = r.reload()
			if err != OK:
				ModLoaderLog.error("Failed to overwrite '%s' (errno %d)" % [PATH_OVER % i, err], ArchipelagoMod.LOG_NAME)
				continue
		r.take_over_path(PATH_ORIG % i)
		ModLoaderLog.info("Overridden '%s'" % PATH_ORIG % i, ArchipelagoMod.LOG_NAME)
