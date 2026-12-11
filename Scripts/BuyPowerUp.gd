extends Control
class_name SellCard

@export var card_frame: TextureRect # image of item
@export var costlabel: Label
@export var powerup_id := ""
@onready var purchasesfx = $AudioStreamPlayer2D
var hovering: bool # checks if mouse hover item

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		
	
	#if is_mouse_over_card():
		#hovering = true
		#card_frame.scale = Vector2(1.2, 1.2)
	#else:
		#hovering = false
		#card_frame.scale = Vector2(1, 1)
		#
#func is_mouse_over_card() -> bool:
	#var mouse_pos: Vector2 = get_global_mouse_position()
	#var sprite_rect = Rect2(card_frame.global_position, card_frame.texture.get_size())
	#return sprite_rect.has_point(mouse_pos)
	
#func _input(event) -> void:
	#if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		#if event.pressed and hovering:
			#var cost = int(costlabel.text)
			#if GlobalStuff.moneyowned >= cost:
				#print("Wow you are a rich man!")
				#GlobalStuff.moneyowned = GlobalStuff.moneyowned - cost
				#GlobalStuff.activecheckforbuy()
				#GlobalStuff.buy_powerup(powerup_id)
				#print(GlobalStuff.moneyowned)
			#elif GlobalStuff.moneyowned <= cost:
				#print("Ha, you are a poor chud")
			#pass
			#putting stuff here will run when card bought
			
			#delete card
			#self.queue_free()



#func _on_button_pressed() -> void:
	#print("hello")
	#GlobalStuff.activecheckforbuy()
	#print(GlobalStuff.checkforbuy)
	#pass # Replace with function body.
	#pass # Replace with function body.


func _on_leaveshop_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Table.tscn")
		
	pass # Replace with function body.


func _on_button_pressed() -> void:

			var cost = int(costlabel.text)
			if GlobalStuff.moneyowned >= cost:
				purchasesfx.play()
				print("Wow you are a rich man!")
				GlobalStuff.moneyowned = GlobalStuff.moneyowned - cost
				GlobalStuff.activecheckforbuy()
				GlobalStuff.buy_powerup(powerup_id)
				print(GlobalStuff.moneyowned)
			elif GlobalStuff.moneyowned <= cost:
				print("Ha, you are a poor chud")
			pass
