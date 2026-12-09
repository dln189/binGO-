extends Node

@onready var text = $MarginContainer/HBoxContainer/textcontainer/Label
@onready var imgholder = $MarginContainer/HBoxContainer/imgcontainer/TextureRect
@export var friendlycatpfp = load("res://SpritesTemp/catphonebad.png")

var callexampledialoguechange = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	exampledialoguechange()
	examplepfpchange()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if callexampledialoguechange == true:
		# basically change this to call(whatever the dialogue is called)
		exampledialoguechange()
		# calls whatever dialogue change u want.
		# same ordeal if u wanna change the image
	pass

func exampledialoguechange():
	text.text = "You put text in here, it will then be set to the text of the Label"
	pass
	
func examplepfpchange():
	imgholder.texture = friendlycatpfp
	# imgholder refers to the texture rect that the img is applied to
	# friendlycatpfp is what you change the image to, this is set at the top
	pass
