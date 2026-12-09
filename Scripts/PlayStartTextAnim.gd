extends Node

@onready var text = $MarginContainer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.text = "Ready?"
	await get_tree().create_timer(1.5).timeout
	text.text = "Set"
	await get_tree().create_timer(1.5).timeout
	text.text = "binGO!"
	await get_tree().create_timer(1).timeout
	text.visible = false
	GlobalStuff.active = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
