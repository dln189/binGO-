extends Button

@onready var clicksfx = $ClickSFX
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _pressed() -> void:
	print("start")
	GlobalStuff.tutorial = false
	GlobalStuff.tutorial2 = true
	GlobalStuff.tutorial3 = false
	GlobalStuff.tutorial4 = false
	GlobalStuff.startgame = false
	GlobalStuff.active = false
	GlobalStuff.gameover = false
	GlobalStuff.hideinventory = false
	GlobalStuff.usedthunderfortutorial = false
	get_tree().change_scene_to_file("res://Scenes/Choosewhattable.tscn")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
