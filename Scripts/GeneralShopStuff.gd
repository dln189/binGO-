extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.get("type") == "powerup"

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var powerup_id: String = data["id"]
	var source_slot: Panel = data["source_slot"]
	get_parent().use_powerup(powerup_id, self)
	source_slot.consume_item()

func _on_pressed() -> void:
	print("pressed")
	for slot in get_tree().get_nodes_in_group("powerup_slots"):
		if slot.powerup_id == "bang":
			slot.purchase_item()
			break
