extends NinePatchRect


var item_slot_scene = preload("res://Scenes/singleopboard.tscn")
var max_rect_size_y = 1000 # some int value 
@export var amountofenemies = 3
func _ready() -> void:
	print("hello")
	for i in range(amountofenemies):
		add_item_slot()
		print("script loaded")
	print("script failed to load")

func add_item_slot():
	var new_item_slot = item_slot_scene.instantiate()
	$ScrollContainer/MarginContainer/HFlowContainer.add_child(new_item_slot)
	
	print(size.y)
	print(new_item_slot.size.y)

	if size.y + new_item_slot.size.y < max_rect_size_y:
		size.y += new_item_slot.size.y
		print(size.y)
