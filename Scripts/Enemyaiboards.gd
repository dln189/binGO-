extends GridContainer
var rng = RandomNumberGenerator.new()
var numbers = []
var random = 0
var completesquares = []
var comparray = []
var bingo = false
var markednumbers = []
var buttons = []
var stop = false
var rngnew = RandomNumberGenerator.new()

@export var bingomessage = Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng.randomize()
	for child in get_children():
		if child is Button:
			buttons.append(child)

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


func _process(delta) -> void:
	if GlobalStuff.gameover == false:
		if stop == false:
			random = rng.randf_range(0, 1)
			print(random)
			if random < .0133:
				checkaiboard()

		
func checkforbingo() -> void:
	# this is set up so a player can get multiple bingos so I was thinking they
	# can get a bonus if they have multiple, e.g a horizontal and vertical through the middle lines 
	var horizontalpossiblebingos = [[0, 1, 2, 3, 4], [5, 6, 7, 8, 9], [10, 11, 12, 13, 14],
	[15, 16, 17, 18, 19], [20, 21, 22, 23, 24]]
	var verticalpossiblebingos = [[0, 5, 10, 15, 20], [1, 6, 11, 16, 21], 
	[2, 7, 12, 17, 22], [3, 8, 13, 18, 23], [4, 9, 14, 19, 24]]
	var diagonalpossiblebingos = [[0, 6, 12, 18, 24], [4, 8, 12, 16, 20]]
	for possiblehorizontalwinninglines in horizontalpossiblebingos:
		if possiblehorizontalwinninglines.all(markednumbers.has):
			print("Bababababababingoooooo! horizontally!")
			GlobalStuff.numberofwinningopponents = GlobalStuff.numberofwinningopponents + 1
			var enemyhorizontalbingo = true # probably gotta make this global later
			bingo = true
			stop = true
			GlobalStuff.halfscore = true
			GlobalStuff.enemycalledbingo = true
		
	for possibleverticalwinninglines in verticalpossiblebingos:
		if possibleverticalwinninglines.all(markednumbers.has):
			print("Bababababababingoooooo! vertically!")
			GlobalStuff.numberofwinningopponents = GlobalStuff.numberofwinningopponents + 1
			var enemyverticalbingo = true # probably gotta make this global later
			bingo = true
			bingo = true
			stop = true
			GlobalStuff.halfscore = true
			GlobalStuff.enemycalledbingo = true


	for possiblediagonalwinninglines in diagonalpossiblebingos:
		if possiblediagonalwinninglines.all(markednumbers.has):
			print("Bababababababingoooooo! diagonally!")
			GlobalStuff.numberofwinningopponents = GlobalStuff.numberofwinningopponents + 1
			var enemydiagonalbingo = true # probably gotta make this global later
			bingo = true
			bingo = true
			stop = true
			GlobalStuff.halfscore = true
			GlobalStuff.enemycalledbingo = true


func checkaiboard() -> void:
	if dead == false:
		for pos in range(buttons.size()):
		#for pos in line:
			var btn = buttons[pos]
			if btn is Button:
				var ball_number = int(btn.text)
				if ball_number in GlobalStuff.callednumbers:
					if pos not in markednumbers:
						markednumbers.append(pos)
						var anim = buttons[pos].get_node("AnimatedSprite2D")
						anim.visible = true
						anim.play("cross")
						checkforbingo()
	



func real_bingo(line: Array) -> bool:
	for pos in line:
		var btn = get_child(pos)
		var ball_number = int(btn.text)
		if not (ball_number in GlobalStuff.callednumbers):
			return false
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
 
func use_powerup(powerup_id: String, target_button: Panel) -> void:
	var indexgrid = target_button.get_index()
	dead = true
	for child in get_children():
		var anim = child.get_node_or_null("AnimatedSprite2D")
		if anim:
			anim.stop()
			anim.frame = 0
			anim.visible = false
		
	#var indexgrid = target_button.get_index()
	#var row = indexgrid / 5
	#if powerup_id == "slow":
	#	get_tree().current_scene.get_node("%NumbersCalled")._slow()
	#if powerup_id == "phone":
	#	var num = int(get_child(indexgrid).text)
	#	get_tree().current_scene.get_node("%NumbersCalled").changecall(num)
	#if powerup_id == "freeze":
	#	get_tree().current_scene.get_node("%NumbersCalled").freeze()
	#if powerup_id == "row check":

	# What im thinking for checking for bingo is we make a bunch of arrays 
	# with the possible victory lines e.g box 1, box 2, box 3, box 4, box 5
	# we make an array for ticked boxes and it checks if the array
	# matches a winning array. Prob only gonna start tonight so feel
	# free to continue this tmrw if its not done and u got some ideas
