extends Node

@onready var enemybingo = $enemycallsbingo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalStuff.startgame = true
	enemybingo.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalStuff.enemycalledbingo == true:
		enemybingo.visible = true
		await get_tree().create_timer(1.5).timeout
		enemybingo.visible = false
		GlobalStuff.enemycalledbingo == true
