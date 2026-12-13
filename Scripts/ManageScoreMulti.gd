extends Node

@onready var text = $CanvasLayer/MarginContainer/HBoxContainer/Label
@onready var basemulti = $CanvasLayer/MarginContainer/HBoxContainer/Label.text
var actualmulti = 0
@onready var sadsfx = $AudioStreamPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.text = str(GlobalStuff.mainbasemulti)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalStuff.halfscore == true:
		adjustmulti()
	if GlobalStuff.doublescore == true:
		adjustmulti()
	if GlobalStuff.mafiagame == true:
		if GlobalStuff.gameover == true:
			if GlobalStuff.mainbasemulti >= 1.5:
				GlobalStuff.wongame = true
			else:
				GlobalStuff.lostgame = true

func adjustmulti():
	if GlobalStuff.halfscore == true:
		if GlobalStuff.tablename == "one":
			GlobalStuff.mainbasemulti *= .8
		GlobalStuff.mainbasemulti /= 2
		GlobalStuff.halfscore = false
		text.text = "%.2f" % GlobalStuff.mainbasemulti
		sadsfx.play()
	if GlobalStuff.doublescore == true:
		GlobalStuff.doublescore = false
		GlobalStuff.mainbasemulti *= (GlobalStuff.numofbingo)
#		text.text = str(GlobalStuff.mainbasemulti)
		text.text = "%.2f" % GlobalStuff.mainbasemulti
