
class_name CustomMessagePopup
extends Control

@onready var continue_button: Button = %ContinueButton
@onready var cancel_button: Button = %CancelButton
@onready var message_label: RichTextLabel = %Message

signal button_pressed(c: bool)

func _ready() -> void :
	continue_button.pressed.connect(_on_confirmed)
	cancel_button.pressed.connect(_on_cancelled)

func _notification(what: int) -> void :
	if what != NOTIFICATION_ACCESSIBILITY_UPDATE: return
	var element: RID = get_accessibility_element()
	DisplayServer.accessibility_update_set_role(element, DisplayServer.ROLE_DIALOG)
	DisplayServer.accessibility_update_set_role_description(element, tr("Dialog"))

func show_message(message: String) -> void :
	GG.logt(GG.LogTag.HighPriority, "Showing message:", message)
	message_label.text = message
	accessibility_name = tr(message)
	GG.set_enabled_and_show(self)
	SoundBus.ignore_focus_sound(cancel_button)
	cancel_button.grab_focus()

func _on_confirmed() -> void :
	GG.set_disabled_and_hide(self)
	button_pressed.emit(true)

func _on_cancelled() -> void:
	GG.set_disabled_and_hide(self)
	button_pressed.emit(false)
