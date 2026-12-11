extends Control

@onready var grid = $CanvasLayer/Invbar/MarginContainer/GridContainer
@onready var tooltip = $CanvasLayer/Tooltip
@onready var tooltip_label = $CanvasLayer/Tooltip/MarginContainer/Label
@onready var inventoryholderthingy = $CanvasLayer

func _ready():
	tooltip.hide()
	for slot in grid.get_children():
		slot.mouse_entered.connect(_on_slot_hovered.bind(slot))
		slot.mouse_exited.connect(_on_slot_unhovered)

func _process(_delta):
	if tooltip.visible:
		tooltip.global_position = get_global_mouse_position() + Vector2(-52, -130)
	if GlobalStuff.hideinventory == true:
		inventoryholderthingy.visible = false
	else:
		inventoryholderthingy.visible = true

func _on_slot_hovered(slot: Panel):
	var tex_rect = slot.get_node("TextureRect")
	if tex_rect.texture != null:
		tooltip_label.text = str(slot.powerup_id)
		tooltip.show()

func _on_slot_unhovered():
	tooltip.hide()
