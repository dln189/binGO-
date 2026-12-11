extends PointLight2D
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(rng.randi_range(5, 10)).timeout
	hide()
	await get_tree().create_timer(rng.randi_range(0.5, 1)).timeout
	show()
	_ready()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	pass # Replace with function body.
