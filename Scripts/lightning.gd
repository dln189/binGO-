extends TextureRect
@onready var lightningsfx = $subtlelightningsfx

func _ready() -> void:
	GlobalStuff.flash_requested.connect(flash)

func flash(indexgrid) -> void:
	if (indexgrid % 5) == 0:
		global_position.x = 375
	if (indexgrid % 5) == 1:
		global_position.x = 435
	if (indexgrid % 5) == 2:
		global_position.x = 495
	if (indexgrid % 5) == 3:
		global_position.x = 560
	if (indexgrid % 5) == 4:
		global_position.x = 625
	
	show()
	lightningsfx.play()
	await get_tree().create_timer(0.3).timeout
	hide()
