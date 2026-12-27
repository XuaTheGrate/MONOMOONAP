## Handles the websocket connection to Archipelago.
## Use [ArchipelagoManager] to handle item send/receive instead of this class.
class_name ArchipelagoWS
extends Node

const UUID_CHARS: String = "0123456789abcdef"
const WS_TIMEOUT_MS: int = 10 * 1000 # 10s

class Version extends RefCounted:
	var major: int
	var minor: int
	var patch: int
	
	func _init(i: int, j: int, k: int) -> void:
		major = i
		minor = j
		patch = k
	
	static func string(s: String) -> Version:
		s = s.lstrip("v")
		var nums: Array = s.split(".")
		return Version.new(int(nums[0]), int(nums[1]), int(nums[2]))
	
	func ge(other: Version) -> bool:
		if major >= other.major: return true
		if major < other.major: return false
		if minor >= other.minor: return true
		if minor < other.minor: return false
		return patch >= other.patch
	
	func lt(other: Version) -> bool:
		if major < other.major: return true
		if major > other.major: return false
		if minor < other.minor: return true
		if minor > other.minor: return false
		return patch < other.patch

var lower_compatible: Version = Version.new(0, 2, 0)
var upper_compatible: Version = Version.new(0, 3, 0)

var address: String
var slot: String
var password: String

var deathlink_enabled: bool = false
var deathlink_time: float = 0.0
var _last_deathlink: float = 0.0
var seed_name: String = ""

var _socket: WebSocketPeer = WebSocketPeer.new()
var _checked_insecure: bool = false

var _connect_start_time: int = -1
var _connecting: bool = false
var _connected: bool = false
var _datapackage_checksums: Dictionary[String, String] = {}
var _player_id: int = 0
var _players: Array[APWSClasses.NetworkPlayer] = []
var _send_queue: Array[int] = []

signal connection_updated(success: bool)

signal packet_room_info(packet: APWSClasses.RoomInfo)
signal packet_connection_refused(packet: APWSClasses.ConnectionRefused)
signal packet_connected(packet: APWSClasses.Connected)
signal packet_location_info(packet: APWSClasses.LocationInfo)
signal packet_received_items(packet: APWSClasses.ReceivedItems)
signal packet_room_update(packet: APWSClasses.RoomUpdate)
signal packet_bounced(packet: APWSClasses.Bounced)
# NOTICE: Use THIS one for reading cached packets as well as received ones
signal packet_data_package(packet: APWSClasses.DataPackage)
# NOTICE: THIS one handles receiving packages ONLY via the websocket, don't use this one
signal packet_data_package_received(packet: APWSClasses.DataPackage)

func is_connected_to_ap() -> bool:
	return _connected

func _init() -> void:
	packet_connection_refused.connect(_on_packet_connection_refused)
	packet_connected.connect(_on_packet_connected)
	
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# I swear to FUCK if a game bypasses this limit I'm going to throw my monitor out my window
	_socket.inbound_buffer_size = 2 ** 23

func _create_url() -> String:
	if not _checked_insecure:
		_checked_insecure = true
		return "ws://%s" % address
	_checked_insecure = false
	return "wss://%s" % address

func connect_to_ap() -> void:
	ModLoaderLog.debug("Begin connection to Archipelago", ArchipelagoMod.LOG_NAME)
	if address == "":
		ModLoaderLog.error("Address empty", ArchipelagoMod.LOG_NAME)
		ArchipelagoMod.instance.ap_ws_connection_failure.emit("Address must not be blank.")
		return
	if slot == "":
		ModLoaderLog.error("Slot empty", ArchipelagoMod.LOG_NAME)
		ArchipelagoMod.instance.ap_ws_connection_failure.emit("Slot must not be blank.")
		return
	ModLoaderLog.info("Connecting to Archipelago...", ArchipelagoMod.LOG_NAME)
	
	# loop twice; first is connecting to ws://, second is wss://
	for i: int in 2:
		var url: String = _create_url()
		ModLoaderLog.info("Connecting to %s" % url, ArchipelagoMod.LOG_NAME)
		_connect_start_time = Time.get_ticks_msec()
		var err: Error = _socket.connect_to_url(url)
		if err != OK:
			if i == 1:
				ArchipelagoMod.instance.ap_ws_connection_failure.emit("Errno %d" % err)
				_socket.close()
				return
			continue
		_connecting = true
		var success: bool = await connection_updated
		if success:
			break
	
	if not _connected:
		ArchipelagoMod.instance.ap_ws_connection_failure.emit("Timed out")
		_socket.close()
		return
	
	var roominfo: APWSClasses.RoomInfo = await packet_room_info
	
	_datapackage_checksums.assign(roominfo.datapackage_checksums)
	seed_name = roominfo.seed_name
	
	if roominfo.password and password == "":
		_connected = false
		_socket.close()
		ArchipelagoMod.instance.ap_ws_connection_failure.emit("Password is required to join.")
		return
	
	_send_connect()

func disconnect_from_ap() -> void:
	ModLoaderLog.info("Disconnecting from Archipelago", ArchipelagoMod.LOG_NAME)
	_socket.close(1000)

func request_location_scouts(locations: Array[int]) -> void:
	if not _connected:
		ModLoaderLog.warning("Attempted to communicate with socket before connected.", ArchipelagoMod.LOG_NAME)
	
	while not _connected:
		await get_tree().create_timer(5.0).timeout
	
	var c: APWSClasses.LocationScouts = APWSClasses.LocationScouts.new(locations, APWSClasses.LocationScoutsHint.Disabled)
	var packet: String = JSON.stringify([c.to_json()])
	ModLoaderLog.debug("Requesting location scouts (len: %d)" % packet.length(), ArchipelagoMod.LOG_NAME)
	var err: Error = _socket.send_text(packet)
	if err != OK:
		ModLoaderLog.error("Failed to send LocationScouts packet (errno %d)" % err, ArchipelagoMod.LOG_NAME)

func queue_send_location(location: int) -> void:
	if location not in _send_queue:
		_send_queue.append(location)

func _get_cached_uuid() -> String:
	if FileAccess.file_exists("user://ap_uuid.txt"):
		ModLoaderLog.info("Using cached uuid", ArchipelagoMod.LOG_NAME)
		return FileAccess.get_file_as_string("user://ap_uuid.txt")
	ModLoaderLog.info("Generating new uuid", ArchipelagoMod.LOG_NAME)
	var n: String = ""
	for i: int in 32:
		if i in [8, 12, 16, 20]:
			n += "-"
		if i == 12:
			n += "4"
		elif i == 16:
			var r: int = (randi() % 16 & 0x3) | 0x8
			n += UUID_CHARS[r]
		else:
			n += UUID_CHARS[randi() % 16]
	var f: FileAccess = FileAccess.open("user://ap_uuid.txt", FileAccess.WRITE)
	ModLoaderLog.info("Saved uuid to user://ap_uuid.txt", ArchipelagoMod.LOG_NAME)
	f.store_string(n)
	f.close()
	return n

func _send_connect() -> void:
	ModLoaderLog.info("Sending Connect packet", ArchipelagoMod.LOG_NAME)
	var c: APWSClasses.Connect = APWSClasses.Connect.new()
	c.name = slot
	c.uuid = _get_cached_uuid()
	c.password = password
	c.slot_data = true
	if deathlink_enabled:
		c.tags.append("DeathLink")
	var packet: String = JSON.stringify([c.to_json()])
	ModLoaderLog.debug("Sending connect packet (len: %d)" % packet.length(), ArchipelagoMod.LOG_NAME)
	var err: Error = _socket.send_text(packet)
	if err != OK:
		ModLoaderLog.error("Failed to send connect packet (errno %d)" % err, ArchipelagoMod.LOG_NAME)

func send_goal() -> void:
	ModLoaderLog.info("Sending Goal packet", ArchipelagoMod.LOG_NAME)
	var c: APWSClasses.StatusUpdate = APWSClasses.StatusUpdate.new(APWSClasses.ClientStatus.GOAL)
	var packet: String = JSON.stringify([c.to_json()])
	ModLoaderLog.debug("Sending goal packet (len: %d)" % packet.length(), ArchipelagoMod.LOG_NAME)
	var err: Error = _socket.send_text(packet)
	if err != OK:
		ModLoaderLog.error("Failed to send goal packet (errno %d)" % err, ArchipelagoMod.LOG_NAME)

func _process(_delta: float) -> void:
	if not _connecting: return
	
	_socket.poll()
	
	var state: WebSocketPeer.State = _socket.get_ready_state()
	
	if state == WebSocketPeer.STATE_CONNECTING:
		if Time.get_ticks_msec() - _connect_start_time > WS_TIMEOUT_MS:
			ModLoaderLog.warning("Connection timed out.", ArchipelagoMod.LOG_NAME)
			_socket.close()
			_connecting = false
			connection_updated.emit(false)
	elif state == WebSocketPeer.STATE_OPEN:
		if not _connected:
			_connected = true
			connection_updated.emit(true)
		
		while _socket.get_available_packet_count() > 0:
			var packet: PackedByteArray = _socket.get_packet()
			if _socket.was_string_packet():
				var text: String = packet.get_string_from_utf8()
				if text.length() < 1000:
					ModLoaderLog.debug("Received data: %s" % text, ArchipelagoMod.LOG_NAME)
				else:
					ModLoaderLog.debug("Received data (len: %d)" % text.length(), ArchipelagoMod.LOG_NAME)
				_process_packet(text)
			else:
				ModLoaderLog.error("Received bytes data of size %d" % packet.size(), ArchipelagoMod.LOG_NAME)
		
		if not _send_queue.is_empty():
			var loc: APWSClasses.LocationChecks = APWSClasses.LocationChecks.new(_send_queue)
			var packet: String = JSON.stringify([loc.to_json()])
			ModLoaderLog.debug("Sending location checks packet (len: %d)" % packet.length(), ArchipelagoMod.LOG_NAME)
			var err: Error = _socket.send_text(packet)
			if err != OK:
				ModLoaderLog.error("Failed to send location checks (errno %d)" % err, ArchipelagoMod.LOG_NAME)
			else:
				_send_queue.clear()
		
		if deathlink_enabled and deathlink_time > _last_deathlink:
			var this_player: APWSClasses.NetworkPlayer = _players[_player_id - 1]
			var packet: APWSClasses.Bounce = APWSClasses.Bounce.deathlink(deathlink_time, this_player.name)
			_last_deathlink = deathlink_time
			var err: Error = _socket.send_text(JSON.stringify([packet.to_json()]))
			if err != OK:
				ModLoaderLog.error("Failed to send death link (errno %d)" % err, ArchipelagoMod.LOG_NAME)
		
		
		
	elif state == WebSocketPeer.STATE_CLOSING:
		#ModLoaderLog.debug("Socket state closing", ArchipelagoMod.LOG_NAME)
		pass
	elif state == WebSocketPeer.STATE_CLOSED:
		ModLoaderLog.warning("Socket closed: errno %d: %s" % [_socket.get_close_code(), _socket.get_close_reason()], ArchipelagoMod.LOG_NAME)
		_connected = false
		_connecting = false
		connection_updated.emit(false)

func _process_packet(packet: String) -> void:
	var data: Array = JSON.parse_string(packet)
	for pack: Dictionary in data:
		match pack['cmd']:
			"RoomInfo":
				var r: APWSClasses.RoomInfo = APWSClasses.RoomInfo.from_json(pack)
				packet_room_info.emit(r)
			"ConnectionRefused":
				var r: APWSClasses.ConnectionRefused = APWSClasses.ConnectionRefused.new(pack)
				packet_connection_refused.emit(r)
			"Connected":
				var r: APWSClasses.Connected = APWSClasses.Connected.new(pack)
				packet_connected.emit(r)
			"LocationInfo":
				var r: APWSClasses.LocationInfo = APWSClasses.LocationInfo.new(pack)
				packet_location_info.emit(r)
			"ReceivedItems":
				var r: APWSClasses.ReceivedItems = APWSClasses.ReceivedItems.new(pack)
				packet_received_items.emit(r)
			"DataPackage":
				var r: APWSClasses.DataPackage = APWSClasses.DataPackage.new(pack)
				packet_data_package_received.emit(r)
			"RoomUpdate":
				var r: APWSClasses.RoomUpdate = APWSClasses.RoomUpdate.new(pack)
				packet_room_update.emit(r)
			"Bounced":
				var r: APWSClasses.Bounced = APWSClasses.Bounced.new(pack)
				packet_bounced.emit(r)

func _on_packet_connection_refused(packet: APWSClasses.ConnectionRefused) -> void:
	var reason: String = "\n".join(packet.errors)
	ModLoaderLog.info("Connection refused: %s" % reason, ArchipelagoMod.LOG_NAME)
	_socket.close()
	_connected = false
	ArchipelagoMod.instance.ap_ws_connection_failure.emit(reason)

func _on_packet_connected(packet: APWSClasses.Connected) -> void:
	_player_id = packet.slot
	_players.assign(packet.players)
	_players.sort_custom(func(a:APWSClasses.NetworkPlayer,b:APWSClasses.NetworkPlayer) -> bool: return a.slot<b.slot)
	
	# NOTICE: 'packet.checked_locations' contains a list of location ids that we already collected
	# We can use this to skip over locations, or we can use a custom save file
	# Either one works
	
	#GetDataPackage
	await _send_get_datapackage(packet.slot_info)
	
	var cur_version: Version = Version.string(packet.slot_data['apworld_version'])
	
	if not cur_version.ge(lower_compatible) or not cur_version.lt(upper_compatible):
		ArchipelagoMod.instance.ap_ws_connection_failure.emit("APWorld version '%s' is incompatible with current mod version." % packet.slot_data['apworld_version'])
		_socket.close()
		_connected = false
		return
	
	ArchipelagoMod.instance.ap_ws_connected.emit()

# NOTICE: this may have a memory issue. not significant enough to warrant investigation yet however
func _get_cached_datapackage(game: String) -> Dictionary:
	if not DirAccess.dir_exists_absolute("user://archipelago_datapackages"):
		ModLoaderLog.debug("Creating datapackage cache folder", ArchipelagoMod.LOG_NAME)
		DirAccess.make_dir_absolute("user://archipelago_datapackages")
	
	if not FileAccess.file_exists("user://archipelago_datapackages/%s.json" % game):
		ModLoaderLog.debug("Cached datapackage for game '%s' not found" % game, ArchipelagoMod.LOG_NAME)
		return {}
	
	var f: FileAccess = FileAccess.open("user://archipelago_datapackages/%s.json" % game, FileAccess.READ)
	var data: Dictionary = JSON.parse_string(f.get_as_text())
	f.close()
	ModLoaderLog.debug("Loaded cached datapackage for game '%s'" % game, ArchipelagoMod.LOG_NAME)
	return data

func _request_single_datapackage(game: String) -> void:
	var packet: APWSClasses.GetDataPackage = APWSClasses.GetDataPackage.new()
	packet.games.append(game)
	ModLoaderLog.debug("Requesting data package for '%s'" % game, ArchipelagoMod.LOG_NAME)
	var err: Error = _socket.send_text(JSON.stringify([packet.to_json()]))
	if err != OK:
		ModLoaderLog.error("Failed to request datapackage for '%s' (errno %d)" % [game, err], ArchipelagoMod.LOG_NAME)

func _store_cache_datapackage(game: String, data: Dictionary) -> void:
	if not DirAccess.dir_exists_absolute("user://archipelago_datapackages"):
		ModLoaderLog.debug("Creating datapackage cache folder", ArchipelagoMod.LOG_NAME)
		DirAccess.make_dir_absolute("user://archipelago_datapackages")
	
	if FileAccess.file_exists("user://archipelago_datapackages/%s.json" % game):
		ModLoaderLog.debug("Deleting cached data for game '%s'" % game, ArchipelagoMod.LOG_NAME)
		DirAccess.remove_absolute("user://archipelago_datapackages/%s.json" % game)
	
	var f: FileAccess = FileAccess.open("user://archipelago_datapackages/%s.json" % game, FileAccess.WRITE)
	f.store_string(JSON.stringify(data))
	f.close()
	ModLoaderLog.debug("Saved datapackage for game '%s'" % game, ArchipelagoMod.LOG_NAME)

func datastorage_set(key: String, values: Dictionary) -> void:
	var packet: APWSClasses.Set = APWSClasses.Set.new()
	packet.default = {}
	packet.want_reply = false
	packet.key = key
	packet.operations.append({
		"operation": "update",
		"value": values
	})
	var err: Error = _socket.send_text(JSON.stringify([packet.to_json()]))
	if err != OK:
		ModLoaderLog.error("Failed to send datastorage update request (errno %d)" % err, ArchipelagoMod.LOG_NAME)

func _send_get_datapackage(slot_info: Dictionary[int, APWSClasses.NetworkSlot]) -> void:
	var package: APWSClasses.DataPackage = APWSClasses.DataPackage.new({"data":{"games":{}}})
	
	for key: int in slot_info.keys():
		var slot: APWSClasses.NetworkSlot = slot_info[key]
		var data: Dictionary = _get_cached_datapackage(slot.game)
		
		if data.get("checksum", "") != "":
			if _datapackage_checksums[slot.game] == data['checksum']:
				ModLoaderLog.debug("DataPackage checksum verified for game '%s'" % slot.game, ArchipelagoMod.LOG_NAME)
				package.data['games'][slot.game] = data
				continue
		ModLoaderLog.debug("DataPackage checksum for game '%s' was invalid, requesting new DataPackage" % slot.game, ArchipelagoMod.LOG_NAME)
		_request_single_datapackage(slot.game)
		var result: APWSClasses.DataPackage = await packet_data_package_received
		data = result['data']['games'][slot.game]
		_store_cache_datapackage(slot.game, data)
		package.data['games'][slot.game] = data
	
	packet_data_package.emit(package)

func _manager_abort_connection(_reason: String) -> void:
	_socket.close(1008)
