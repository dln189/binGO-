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
	GlobalStuff.inventory_changed.connect(_update_inv)


func _update_inv() -> void:
	var freezecount = GlobalStuff.inv.count("freeze")
	var colomcheckcount = GlobalStuff.inv.count("colom check")
	var rowcheckcount = GlobalStuff.inv.count("row check")
	var phonecount = GlobalStuff.inv.count("phone")
	var slowcount = GlobalStuff.inv.count("slow")
	var splashcount = GlobalStuff.inv.count("Splash")
	
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel.powerups = colomcheckcount
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel2.powerups = freezecount
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel3.powerups = rowcheckcount
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel4.powerups = phonecount
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel5.powerups = slowcount
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel6.powerups = splashcount
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel.updatetext()
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel2.updatetext()
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel3.updatetext()
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel4.updatetext()
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel5.updatetext()
	$CanvasLayer/Invbar/MarginContainer/GridContainer/Panel6.updatetext()
	
	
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
