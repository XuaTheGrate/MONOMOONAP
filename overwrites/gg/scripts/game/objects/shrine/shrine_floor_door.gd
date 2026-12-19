@tool
extends "res://gg/scripts/game/objects/shrine/shrine_floor_door.gd"



func _on_door_pressed() -> void :
	## <vanilla>
	if not is_locked: return
	_blink_sequence_id += 1
	var sequence_id: int = _blink_sequence_id
	for i: int in range(riddles.size()):

		blink_riddle_sfx.play_positional(global_position)
		number_slots[i].play_animation(2)
		await get_tree().create_timer(blink_duration, false).timeout
		if sequence_id != _blink_sequence_id:

			if i > 0:
				number_slots[i].play_animation(1 if riddles[i].is_correct else 0)
			return

		if riddles[i].is_correct:
			riddle_correct_sfx.play_positional(global_position)
			number_slots[i].play_animation(1)
			## </vanilla>
			var bulb_number: int = first_room_number + i - 1
			var location_id: int = 9000 + bulb_number
			ArchipelagoManager.instance.check_location_with_popup(location_id)
			## <vanilla>
		else:
			riddle_incorrect_sfx.play_positional(global_position)
			number_slots[i].play_animation(0)
		if not is_pressed:
			break
		await get_tree().create_timer(delay_to_next_number_slot, false).timeout
		if sequence_id != _blink_sequence_id or not is_pressed:
			break
	## </vanilla>
