extends Panel

@onready var icon: TextureRect = $TextureRect
@export var powerup_id: String = "bang"
@export var powerups: int = 1
@onready var count_label: Label = get_node_or_null("TextureRect/Count")

func _ready() -> void:
	if count_label:
		count_label.text = str(powerups)

func updatetext() -> void:
	count_label.text = str(powerups)

func _get_drag_data(_at_position: Vector2) -> Variant:
	if icon.texture == null:
		return null

	var preview := duplicate()
	var c := Control.new()
	c.add_child(preview)
	preview.position -= Vector2(40, 40)
	preview.self_modulate = Color.TRANSPARENT
	c.modulate = Color(c.modulate,)
	set_drag_preview(c)

	# Return a dictionary with the item info and a reference to this slot
	return {
		"type": "powerup",
		"id": powerup_id,
		"texture": icon.texture,
		"source_slot": self
	}

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.get("type") == "powerup"

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var source: Panel = data["source_slot"]
	if source == self:
		return
	# Swap items between inventory slots
	var temp := icon.texture
	icon.texture = source.icon.texture
	source.icon.texture = temp

func consume_item() -> void:
	#powerups -= 1
	#count_label.text = str(powerups)
	if powerup_id == "colom check":
		GlobalStuff.usedthunderfortutorial = true
	GlobalStuff.remove_powerup(powerup_id)
	#if powerups <= 0:
		#powerups = 0
		#icon.texture = null
		#powerup_id = ""
		
#func purchase_item() -> void:
##	if GlobalStuff.checkforbuy == true:
		#powerups += 1
		#count_label.text = str(powerups)
		#GlobalStuff.deactivecheckforbuy()
		##
#
#func _process(delta) -> void:
	#if GlobalStuff.checkforbuy == true:
		#if GlobalStuff.checkforwhattobuy == powerup_id:
			#purchase_item()
