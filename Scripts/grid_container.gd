extends GridContainer
var rng = RandomNumberGenerator.new()
var numbers = []
var random = 0
var completesquares = []
var comparray = []
var bingo = false
@onready var crossingoutsfx = $Crossingoutsfxfinal
@onready var sadsfx = $Sad
@onready var happysfx = $Celebration
@onready var booingsfx = $Booing
@onready var youlosesfx = $Youlose
@onready var rubbingoursfx = $rubbingoutsfx
@onready var clinksfx = $clink
@onready var slowsfx = $Slow
@onready var freezesfx = $Freeze
@onready var phonesfx = $Phone
var numofbingo = 0
var checkforbingoisdone = false

@export var bingomessage = Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalStuff.gameover = false
	GlobalStuff.doublescore = false
	rng.randomize()
	var buttons = get_children()
	GlobalStuff.inventory_changed.emit.call_deferred()
	for i in range(5): 
		var number = gennumbersB()
		var button = buttons[i * 5]
		button.text = str(number)
	
	for i in range(5):
		var number = gennumbersI()
		var button = buttons[(i * 5)+1]
		button.text = str(number)

	for i in range(5):
		var number = gennumbersN()
		var button = buttons[(i * 5)+2]
		if i == 2:
			button.text = "Free Space"
		else:
			button.text = str(number)
		
	for i in range(5):
		var number = gennumbersG()
		var button = buttons[(i * 5)+3]
		button.text = str(number)
		
	for i in range(5):
		var number = gennumbersO()
		var button = buttons[(i * 5)+4]
		button.text = str(number)

	for button in buttons:
		if button is Button:
			button.pressed.connect(button_toggled.bind(button))



func button_toggled(button: Button) -> void:
	if GlobalStuff.active == false:
		return
	if GlobalStuff.active == true:
#	if Enemyaiboards.gameover == false:
		
		var pos = button.get_index()
		var anim = button.get_node("AnimatedSprite2D")
		if button.button_pressed:
			crossingoutsfx.play()
			completesquares.append(int(button.text))
			#free space is 0, need to write that into called by default!
			comparray.append(pos)
			anim.visible = true
			anim.play("cross")
		else:
			completesquares.erase(int(button.text))
			comparray.erase(pos)
	#		rubbingoursfx.play()
	#		anim.play("cross", -1, true)
	#		await anim.animation_finished
	#		anim.stop()
	#		anim.frame = 0
			anim.visible = false
		
func _on_button_pressed() -> void:
	if GlobalStuff.active == true:
		# this is set up so a player can get multiple bingos so I was thinking they
		# can get a bonus if they have multiple, e.g a horizontal and vertical through the middle lines 
		var horizontalpossiblebingos = [[0, 1, 2, 3, 4], [5, 6, 7, 8, 9], [10, 11, 12, 13, 14],
		[15, 16, 17, 18, 19], [20, 21, 22, 23, 24]]
		var verticalpossiblebingos = [[0, 5, 10, 15, 20], [1, 6, 11, 16, 21], 
		[2, 7, 12, 17, 22], [3, 8, 13, 18, 23], [4, 9, 14, 19, 24]]
		var diagonalpossiblebingos = [[0, 6, 12, 18, 24], [4, 8, 12, 16, 20]]
		for possiblehorizontalwinninglines in horizontalpossiblebingos:
			if possiblehorizontalwinninglines.all(comparray.has) and real_bingo(possiblehorizontalwinninglines):
				print("Bababababababingoooooo! horizontally!")
				var horizontalbingo = true # probably gotta make this global later
				happysfx.play()
				bingo = true
				GlobalStuff.doublescore = true
				GlobalStuff.gameover = true
				GlobalStuff.numofbingo += 1
				checkforbingoisdone = true
			else:
				if bingo == false:
					GlobalStuff.halfscore = true
					print("incorrect bingo")
			
		for possibleverticalwinninglines in verticalpossiblebingos:
			if possibleverticalwinninglines.all(comparray.has) and real_bingo(possibleverticalwinninglines):
				print("Bababababababingoooooo! vertically!")
				var verticalbingo = true # probably gotta make this global later
				bingo = true
				happysfx.play()
				bingo = true
				GlobalStuff.doublescore = true
				GlobalStuff.gameover = true
				GlobalStuff.numofbingo += 1
				checkforbingoisdone = true
			else:
				if bingo == false:
					GlobalStuff.halfscore = true
					print("incorrect bingo")
		for possiblediagonalwinninglines in diagonalpossiblebingos:
			if possiblediagonalwinninglines.all(comparray.has) and real_bingo(possiblediagonalwinninglines):
				print("Bababababababingoooooo! diagonally!")
				var diagonalbingo = true # probably gotta make this global later
				bingo = true
				happysfx.play()
				bingo = true
				GlobalStuff.doublescore = true
				GlobalStuff.gameover = true
				GlobalStuff.numofbingo += 1
				checkforbingoisdone = true
			else:
				if bingo == false:
					GlobalStuff.halfscore = true
					print("incorrect bingo")

func real_bingo(line: Array) -> bool:
	for pos in line:
		var btn = get_child(pos)
		var ball_number = int(btn.text)
		if not (ball_number in GlobalStuff.callednumbers):
			return false
		return true
	return true


func gennumbersB() -> int:
		random = rng.randi_range(1, 15)
		if random in numbers:
			return gennumbersB()
		else:
			numbers.append(random)
			return random

func gennumbersI() -> int:
		random = rng.randi_range(16, 30)
		if random in numbers:
			return gennumbersI()
		else:
			numbers.append(random)
			return random

func gennumbersN() -> int:
		random = rng.randi_range(31, 45)
		if random in numbers:
			return gennumbersN()
		else:
			numbers.append(random)
			return random

func gennumbersG() -> int:
		random = rng.randi_range(46, 60)
		if random in numbers:
			return gennumbersG()
		else:
			numbers.append(random)
			return random

func gennumbersO() -> int:
		random = rng.randi_range(61, 75)
		if random in numbers:
			return gennumbersO()
		else:
			numbers.append(random)
			return random

func use_powerup(powerup_id: String, target_button: Button) -> void:
	var indexgrid = target_button.get_index()
	var row = indexgrid / 5
	if powerup_id == "slow":
		slowsfx.play()
		get_tree().current_scene.get_node("%NumbersCalled")._slow()
	if powerup_id == "phone":
		phonesfx.play()
		var num = int(get_child(indexgrid).text)
		get_tree().current_scene.get_node("%NumbersCalled").changecall(num)
	if powerup_id == "freeze":
		freezesfx.play()
		get_tree().current_scene.get_node("%NumbersCalled").freeze()
	if powerup_id == "row check":
		clinksfx.play()
		if row == 0:
			for i in range(5):
				var btn = get_child(row * 5 + i)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if row == 1:
			for i in range(5):
				var btn = get_child(row * 5 + i)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if row == 2:
			for i in range(5):
				var btn = get_child(row * 5 + i)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if row == 3:
			for i in range(5):
				var btn = get_child(row * 5 + i)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if row == 4:
			for i in range(5):
				var btn = get_child(row * 5 + i)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
	if powerup_id == "colom check":
		if (indexgrid % 5) == 0:
			GlobalStuff.flash_requested.emit(indexgrid)
			for i in range(5):
				var btn = get_child(i * 5 + 0)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if (indexgrid % 5) == 1:
			GlobalStuff.flash_requested.emit(indexgrid)
			for i in range(5):
				var btn = get_child(i * 5 + 1)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if (indexgrid % 5) == 2:
			GlobalStuff.flash_requested.emit(indexgrid)
			for i in range(5):
				var btn = get_child(i * 5 + 2)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false
		if (indexgrid % 5) == 3:
			GlobalStuff.flash_requested.emit(indexgrid)
			for i in range(5):
				var btn = get_child(i * 5 + 3)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false

		if (indexgrid % 5) == 4:
			GlobalStuff.flash_requested.emit(indexgrid)
			for i in range(5):
				var btn = get_child(i * 5 + 4)
				var num = int(btn.text)
				var pos = btn.get_index()
				var anim = btn.get_node("AnimatedSprite2D")
				if num in GlobalStuff.callednumbers:
					if num in completesquares:
						pass
					else:
						comparray.append(pos)
						completesquares.append(int(btn.text))
						btn.button_pressed = true
						anim.visible = true
						anim.play("cross")
				else:
					completesquares.erase(int(btn.text))
					comparray.erase(pos)
					btn.button_pressed = false
					anim.stop()
					anim.frame = 0
					anim.visible = false

func _process(delta) -> void:
	if GlobalStuff.gameover == true:
		if checkforbingoisdone == true:
			checkforbingoisdone = false
			GlobalStuff.doublescore = true
			GlobalStuff.moneyowned += GlobalStuff.mainbasemulti*GlobalStuff.reward
		GlobalStuff.active = false
		get_tree().change_scene_to_file.call_deferred("res://Scenes/Choosewhattable.tscn")
		
