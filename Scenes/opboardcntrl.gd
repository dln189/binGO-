extends Panel

@onready var gridcon = get_parent().get_node("MarginContainer/GridContainer")

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.get("type") == "powerup"
	print("eywrawyur")

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var powerup_id: String = data["id"]
	if powerup_id == "splash":
		gridcon.use_powerup(powerup_id, self)
		GlobalStuff.remove_powerup(powerup_id)
