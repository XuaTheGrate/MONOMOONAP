@tool
class_name ConnectMenu
extends MenuBase

signal connection_success
signal connection_failure(reason: String)

var _preferences: Preferences

func _ready() -> void :
	if Engine.is_editor_hint(): return
	
	ArchipelagoMod.instance.ap_ws_connected.connect(_on_ap_ws_connected)
	ArchipelagoMod.instance.ap_ws_connection_failure.connect(_on_ap_ws_connection_failure)
	ArchipelagoMod.instance.manager.abort_connection.connect(_on_ap_ws_connection_failure)
	_preferences = Preferences.load()
	super()

func show_menu() -> void :
	%AddressInput.text = _preferences.address
	%SlotInput.text = _preferences.slot
	%PasswordInput.text = _preferences.password
	%DeathLinkCheck.value_index = 1 if _preferences.deathlink else 0
	super()

func _on_ap_ws_connected() -> void:
	connection_success.emit()
	%ConnectButton.disabled = false
	%BackButton.disabled = false
	$SavingIcon.visible = false
	%DeathLinkCheck.disabled = false
	%AddressInput.editable = true
	%SlotInput.editable = true
	%PasswordInput.editable = true
	
	_preferences.address = %AddressInput.text
	_preferences.slot = %SlotInput.text
	_preferences.password = %PasswordInput.text
	_preferences.deathlink = %DeathLinkCheck.value_index == 1
	_preferences.save()

func _on_ap_ws_connection_failure(reason: String) -> void:
	connection_failure.emit(reason)
	%ConnectButton.disabled = false
	%BackButton.disabled = false
	%DeathLinkCheck.disabled = false
	$SavingIcon.visible = false
	%AddressInput.editable = true
	%SlotInput.editable = true
	%PasswordInput.editable = true

func _on_connect_button_pressed() -> void:
	%ConnectButton.disabled = true
	%BackButton.disabled = true
	%DeathLinkCheck.disabled = true
	$SavingIcon.visible = true
	%AddressInput.editable = false
	%SlotInput.editable = false
	%PasswordInput.editable = false
	ArchipelagoMod.instance.connect_to_ap(
		%AddressInput.text,
		%SlotInput.text,
		%PasswordInput.text,
		%DeathLinkCheck.value_index == 0
	)
