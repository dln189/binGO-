extends Node

@onready var blueselectedtext = $MarginContainer/Blueball/Label
@onready var blueball = $MarginContainer/Blueball
@onready var redselectedtext = $MarginContainer/Redball2/Label
@onready var redball = $MarginContainer/Redball2
@onready var yellowselectedtext = $MarginContainer/Yellowball3/Label
@onready var yellowball = $MarginContainer/Yellowball3
@onready var greenselectedtext = $MarginContainer/Greenball4/Label
@onready var greenball = $MarginContainer/Greenball4
@onready var orangeselectedtext = $MarginContainer/Orangeball5/Label
@onready var orangeball = $MarginContainer/Orangeball5
@onready var ballholder = $MarginContainer/AnimatedSprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalStuff.active == true:
		ballholder.play("balls")
	if GlobalStuff.active == false:
		ballholder.stop()
	if GlobalStuff.ballcolor == "blue":
		redball.visible = false
		yellowball.visible = false
		greenball.visible = false
		orangeball.visible = false
		blueselectedtext.visible = true
		blueball.visible = true
		blueselectedtext.text = GlobalStuff.balltext
	elif GlobalStuff.ballcolor == "red":
		blueball.visible = false
		yellowball.visible = false
		greenball.visible = false
		orangeball.visible = false
		blueselectedtext.visible = true
		redball.visible = true
		redselectedtext.text = GlobalStuff.balltext
	elif GlobalStuff.ballcolor == "yellow":
		blueball.visible = false
		redball.visible = false
		greenball.visible = false
		orangeball.visible = false
		blueselectedtext.visible = true
		yellowball.visible = true
		yellowselectedtext.text = GlobalStuff.balltext
	elif GlobalStuff.ballcolor == "green":
		blueball.visible = false
		redball.visible = false
		yellowball.visible = false
		orangeball.visible = false
		blueselectedtext.visible = true
		greenball.visible = true
		greenselectedtext.text = GlobalStuff.balltext
	elif GlobalStuff.ballcolor == "orange":
		blueball.visible = false
		yellowball.visible = false
		greenball.visible = false
		greenball.visible = false
		blueselectedtext.visible = true
		orangeball.visible = true
		orangeselectedtext.text = GlobalStuff.balltext
	else:
		blueball.visible = false
		redball.visible = false
		yellowball.visible = false
		greenball.visible = false
		orangeball.visible = false
	pass
