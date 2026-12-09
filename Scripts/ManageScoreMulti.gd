extends Node

@onready var text = $MarginContainer/Label
@onready var basemulti = $MarginContainer/Label.text
var actualmulti = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	actualmulti = float(text.text)
	text.text = str(actualmulti)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(actualmulti)
	if GlobalStuff.halfscore == true:
		adjustmulti()
	if GlobalStuff.doublescore == true:
		adjustmulti()

func adjustmulti():
	if GlobalStuff.halfscore == true:
		actualmulti /= 2
		GlobalStuff.halfscore = false
		text.text = str(actualmulti)
	if GlobalStuff.doublescore == true:
		actualmulti *= 2
		GlobalStuff.doublescore = false
		text.text = str(actualmulti)
