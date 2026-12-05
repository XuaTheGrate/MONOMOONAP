class_name ArchipelagoSave
extends Resource

## List of collected location IDs
@export var locations: Array[int]
## List of received item IDs
@export var items: Dictionary[int, int] = {}
## List of received Orb counts
@export var orbs: Dictionary[int, int] = {
	3000: 0,
	3100: 0,
	3200: 0,
	3300: 0,
}
@export var moon_fragments: int = 0
@export var golden_quills: int = 0

func save_to_disk(seed_: String, slot: int) -> void:
	var filename: String = "user://apsave_%s_%d.tres" % [seed_, slot]
	ResourceSaver.save(self, filename)
	ModLoaderLog.debug("Saved AP data to disk", ArchipelagoMod.LOG_NAME)

static func load_from_disk(seed_: String, slot: int) -> ArchipelagoSave:
	var filename: String = "user://apsave_%s_%d.tres" % [seed_, slot]
	if ResourceLoader.exists(filename):
		ModLoaderLog.debug("Loading existing save data", ArchipelagoMod.LOG_NAME)
		var r: ArchipelagoSave = ResourceLoader.load(filename, "ArchipelagoSave")
		return r
	ModLoaderLog.debug("Creating new AP save data", ArchipelagoMod.LOG_NAME)
	return ArchipelagoSave.new()
