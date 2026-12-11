extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	var cost = 0
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.moneyowned -= cost
		GlobalStuff.tablename = "one"
		GlobalStuff.numberofops = 2
		GlobalStuff.mainbasemulti = 2
		GlobalStuff.reward = 100
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")

func _on_button_pressed2() -> void:
	var cost = 200
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.tablename = "two"
		GlobalStuff.numberofops = 3
		GlobalStuff.mainbasemulti = 4
		GlobalStuff.reward = 200
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")

func _on_button_pressed3() -> void:
	var cost = 800
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.tablename = "three"
		GlobalStuff.numberofops = 4
		GlobalStuff.mainbasemulti = 8
		GlobalStuff.reward = 800
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")

func _on_button_pressed4() -> void:
	var cost = 3200
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.tablename = "four"
		GlobalStuff.numberofops = 5
		GlobalStuff.mainbasemulti = 2.5
		GlobalStuff.reward = 3200
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")

func _on_button_pressed5() -> void:
	var cost = 8000
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.tablename = "five"
		GlobalStuff.numberofops = 6
		GlobalStuff.mainbasemulti = 2
		GlobalStuff.reward = 8000
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")

func _on_button_pressed6() -> void:
	var cost = 12000
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.moneyowned -= cost
		GlobalStuff.tablename = "six"
		GlobalStuff.numberofops = 7
		GlobalStuff.mainbasemulti = 2
		GlobalStuff.reward = 12000
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")

func _on_button_pressed7() -> void:
	var cost = 30000
	if GlobalStuff.moneyowned >= cost:
		GlobalStuff.moneyowned -= cost
		GlobalStuff.tablename = "seven"
		GlobalStuff.numberofops = 8
		GlobalStuff.mainbasemulti = 100
		GlobalStuff.reward = 30000
		get_tree().change_scene_to_file("res://Scenes/Table.tscn")
