extends Control

var item_slot_scene = preload("res://Scenes/singleopboard.tscn")
@onready var board_container = $holdsenemieshere

var should_spawn = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawnenemyboards()
	pass # Replace with function body.

func spawnenemyboards():
	for child in board_container.get_children():
		child.queue_free()

	for i in range(GlobalStuff.numberofops):
		var board = item_slot_scene.instantiate()
		board_container.add_child(board)
	
	
		
