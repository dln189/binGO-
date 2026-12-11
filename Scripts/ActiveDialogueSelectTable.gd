extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GlobalStuff.tutorial == false:
		GlobalStuff.selecttable = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
