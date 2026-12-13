extends Node

@onready var leftarrow = $CanvasLayer/MarginContainer2/HBoxContainer/LeftArrow
@onready var rightarrow = $CanvasLayer/MarginContainer2/HBoxContainer/RightArrow
@onready var mainbutton = $CanvasLayer/MarginContainer2/HBoxContainer/TableDecision
@onready var clicksfx = $AudioStreamPlayer2D
@onready var checkposition = 0
# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if checkposition <= -1:
		checkposition = 0
	if checkposition == 0:
		mainbutton.text = "Table 1:
cost for entry: 0
base reward: 100
enemies: 2"
	elif checkposition == 1:
		mainbutton.text = "Table 2:
cost for entry: 200
multi: 4x
enemies: 3"
	elif checkposition == 2:
		mainbutton.text = "Table 3:
cost for entry: 800
multi: 8x
enemies: 4"
	elif checkposition == 3:
		mainbutton.text = "Table 4:
cost for entry: 3000
multi: 3x
enemies: 5"
	elif checkposition == 4:
		mainbutton.text = "Mafia table:
		cost for entry: 8000
		mutli: 6x
		enemies: 9
		"
	#elif checkposition == 4:
		#mainbutton.text = "Table 5:
#cost for entry: 8000
#multi: 2x
#enemies: 6"
	#elif checkposition == 5:
		#mainbutton.text = "Table 6:
#cost for entry: 12000
#multi: 2x
#enemies: 7"
	#elif checkposition == 6:
		#mainbutton.text = "Mafia table:
#cost for entry: 30000
#multi: 100x
#enemies: 8"
	#elif checkposition == 7:
		#checkposition = 6
	#else:
		#print("something went wrong in the choosetablescript for checkposition")
	#
func _on_right_arrow_pressed_right() -> void:
	checkposition += 1
	if checkposition < 7:
		clicksfx.play()
	
	
func _on_left_arrow_pressed_left() -> void:
	checkposition -= 1
	if checkposition > -1:
		clicksfx.play()

func _on_table_decision_pressedmain() -> void:
	clicksfx.play()
	GlobalStuff.tutorial4 = true
	if checkposition == 0:
		var cost = 0
		leftarrow.visible = false
		if GlobalStuff.moneyowned >= cost:
			GlobalStuff.moneyowned -= cost
			GlobalStuff.newcheckformafia = false
			GlobalStuff.moneyowned -= cost
			GlobalStuff.tablename = "one"
			GlobalStuff.numberofops = 2
			GlobalStuff.mainbasemulti = 2
			GlobalStuff.reward = 100
			GlobalStuff.mafiagame = false
			get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	if checkposition == 1:
		var cost = 200
		if GlobalStuff.moneyowned >= cost:
			GlobalStuff.moneyowned -= cost
			GlobalStuff.newcheckformafia = false
			GlobalStuff.tablename = "two"
			GlobalStuff.numberofops = 3
			GlobalStuff.mainbasemulti = 4
			GlobalStuff.reward = 200
			GlobalStuff.mafiagame = false
			get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	if checkposition == 2:
		var cost = 800
		if GlobalStuff.moneyowned >= cost:
			GlobalStuff.moneyowned -= cost
			GlobalStuff.newcheckformafia = false
			GlobalStuff.tablename = "three"
			GlobalStuff.numberofops = 4
			GlobalStuff.mainbasemulti = 8
			GlobalStuff.reward = 800
			GlobalStuff.mafiagame = false
			get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	if checkposition == 3:
		var cost = 3200
		if GlobalStuff.moneyowned >= cost:
			GlobalStuff.moneyowned -= cost
			GlobalStuff.newcheckformafia = false
			GlobalStuff.tablename = "four"
			GlobalStuff.numberofops = 5
			GlobalStuff.mainbasemulti = 2.5
			GlobalStuff.reward = 3200
			GlobalStuff.mafiagame = false
			get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	if checkposition == 4:
		var cost = 8000
		if GlobalStuff.moneyowned >= cost:
			GlobalStuff.moneyowned -= cost
			GlobalStuff.newcheckformafia = false
			GlobalStuff.moneyowned -= cost
			GlobalStuff.tablename = "seven"
			GlobalStuff.numberofops = 6
			GlobalStuff.mainbasemulti = 6
			GlobalStuff.reward = 48000
			GlobalStuff.mafiagame = true
			get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	if checkposition == 5:
		checkposition = 4
		
	#if checkposition == 4:
		#var cost = 8000
		#if GlobalStuff.moneyowned >= cost:
			#GlobalStuff.moneyowned -= cost
			#GlobalStuff.newcheckformafia = false
			#GlobalStuff.tablename = "five"
			#GlobalStuff.numberofops = 6
			#GlobalStuff.mainbasemulti = 2
			#GlobalStuff.reward = 8000
			#GlobalStuff.mafiagame = false
			#get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	#if checkposition == 5:
		#var cost = 12000
		#if GlobalStuff.moneyowned >= cost:
			#GlobalStuff.newcheckformafia = false
			#GlobalStuff.moneyowned -= cost
			#GlobalStuff.tablename = "six"
			#GlobalStuff.numberofops = 7
			#GlobalStuff.mainbasemulti = 2
			#GlobalStuff.reward = 12000
			#GlobalStuff.mafiagame = false
			#get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	#if checkposition == 6:
		#rightarrow.disabled = false
		#var cost = 30000
		#if GlobalStuff.moneyowned >= cost:
			#GlobalStuff.moneyowned -= cost
			#GlobalStuff.newcheckformafia = false
			#GlobalStuff.moneyowned -= cost
			#GlobalStuff.tablename = "seven"
			#GlobalStuff.numberofops = 8
			#GlobalStuff.mainbasemulti = 3
			#GlobalStuff.reward = 30000
			#GlobalStuff.mafiagame = true
			#get_tree().change_scene_to_file("res://Scenes/Shop.tscn")
	#if checkposition >=7:
		#checkposition = 6
