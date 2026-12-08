extends Button

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.get("type") == "powerup"

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var powerup_id: String = data["id"]
	var source_slot: Panel = data["source_slot"]
	print(data)
	get_parent().use_powerup(powerup_id, self)
	source_slot.consume_item()

			
