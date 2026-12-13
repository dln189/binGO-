extends Node

@onready var enemybingo = $enemycallsbingo


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalStuff.startgame = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
