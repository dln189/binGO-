extends Node

@onready var soldout = $Label2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
					if GlobalStuff.inv.count("colom check") == 3:
						soldout.visible = true
