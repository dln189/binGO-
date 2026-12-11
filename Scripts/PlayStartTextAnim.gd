extends Node

@onready var text = $MarginContainer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.visible = false
func dostuff():
		GlobalStuff.startgame = false
		text.visible = true
		text.text = "Ready?"
		await get_tree().create_timer(1).timeout
		text.text = "Set"
		await get_tree().create_timer(1).timeout
		text.text = "binGO!"
		await get_tree().create_timer(0.5).timeout
		text.visible = false
		GlobalStuff.active = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalStuff.startgame == true:
			GlobalStuff.startgame = false
			dostuff()
	print (GlobalStuff.startgame)
	print(GlobalStuff.balltext)
	print(GlobalStuff.ballcolor)
