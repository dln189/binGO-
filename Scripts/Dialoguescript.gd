extends Node

@onready var text = $CanvasLayer/MarginContainer/HBoxContainer/textcontainer/MarginContainer/Label
@onready var imgholder = $CanvasLayer/MarginContainer/HBoxContainer/imgcontainer/TextureRect
@export var friendlycatpfp = load("res://SpritesTemp/catphonebad.png")
@export var shopcatpfp = load("res://SpritesTemp/homelesscatbad.png")
@onready var dialogue_text = " a "
@export var textspeed: float = 2.0
var checkforskip = 0
signal continueinput
signal usedthunderitem
signal tutorialgamewon
var current_tween: Tween
signal clickedtableone

var callexampledialoguechange = false
var shoptutorialrunning = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	examplepfpchange()
	if GlobalStuff.tutorial2 == true:
			GlobalStuff.tutorial2 = false
			GlobalStuff.tutorial3 = true
	call_deferred("pickdialogue")

func pickdialogue():
	var inselecttable = GlobalStuff.selecttable
	var inshop = GlobalStuff.shopactive
	GlobalStuff.selecttable = false
	GlobalStuff.shopactive = false
	
	if GlobalStuff.tutorial == true:
		GlobalStuff.tutorial = false
		runtutorial()
		return
	if GlobalStuff.wongame or GlobalStuff.lostgame:
		var won = GlobalStuff.wongame
		GlobalStuff.wongame = false
		GlobalStuff.lostgame = false
		GlobalStuff.mafiagame = false
		GlobalStuff.gameover = false
		if won == true:
			await gamewon()
		else:
			await gamelost()
		if inselecttable == true:
			runselecttable()
		return
	
	if inselecttable and GlobalStuff.tutorial3:
		GlobalStuff.tutorial3 = false
		tutorialchoosewhattable()
		return
	if inselecttable:
		runselecttable()
		return
	if inshop == true:
		if GlobalStuff.tutorial4 == true:
			if GlobalStuff.shoptutorialdone == false:
				GlobalStuff.shoptutorialdone = true
				shopdialoguetutorial()
				return
	if inshop == true:
		if GlobalStuff.mafiagame == true:
			runmafiadialogue()
			return
	if inshop == true:
		runshop()
func gamewon():
	showdialoguestuf()
	showdialogue("Well done, lil kit,  you made it to the top and won; I couldn't be more PURRRoud. With enough money to purchase as much fish as you want, all that's left is to keep winning and take the mafia for all they've got. Good luck, lil kit.")
	await continueinput
	showdialogue("Thanks so much for playing binGO, and best of luck for the future lil kit.")
	await continueinput
	hidedialoguestuff()
func gamelost():
	showdialoguestuf()
	showdialogue("Well, damn, kid, so close yet so far. If we truly want to make it big, we gotta win more than that; give it another try and let's make some real profit so we can live the easy life.")
	await continueinput
	hidedialoguestuff()
	
func runmafiadialogue():
	showdialoguestuf()
	GlobalStuff.hideinventory = true
	showdialogue("Well, lil kit, looks like this is it. Win this, and we can live the easy life from here; use your items to their fullest potential and win big.")
	await continueinput
	imgholder.texture = shopcatpfp
	showdialogue("What you lookin to buy lil kit?")
	await continueinput
	GlobalStuff.hideinventory = false
	hidedialoguestuff()
	imgholder = friendlycatpfp

	
func runtutorial():
	GlobalStuff.hideinventory = true
	showdialogue("This is it, lil kit; you're almost ready for your first game; just gotta go over the basics. After this, we will be one step closer to challenging the cat mafia.

")
	await continueinput
	showdialogue("Alright, the road to mastering binGO is a simple one: simply watch for what numbers are called in the top left and mark them off as you see em, but be careful; calling a false bingo will cause a harsh penalty on your winnings.")
	await continueinput
	showdialogue("Well then, I'll show you our secret weapon to climb the ranks, I have gathered a wide range of underground PURRRRoducts that can give us an edge against the other players, use them efficiently and there is no way we can lose, click to continue then try dragging the lightning bolt onto the centre column.")
	await continueinput
	hidedialoguestuff()
	GlobalStuff.hideinventory = false
	await usedthunderitem # come back to add this
	GlobalStuff.hideinventory = true
	showdialoguestuf()
	showdialogue("This shocking game changer has the ability to show you which boxes should be marked off in a collum. Make sure to use this before calling bingo to make sure you aren't calling a false binGO! To call bingo, simply click the bingo button at the top of the sheet.")
	await continueinput
	showdialogue("The magnifying glass will check for tiles along the row that you place it on, similar to the lightning bolt.")
	await continueinput
	showdialogue("You can also use the ice cube to freeze the game temporarily.")
	await continueinput
	showdialogue("You can call me using the phone powerup, I'll pull some strings and change the next called number to be the one you dropped the item onto.")
	await continueinput
	showdialogue("The clock can slow down time for 10 seconds.")
	await continueinput
	showdialogue("If you notice an opponent at the top of the screen is near a bingo, use a water balloon to wash away all the marks on their board.")
	await continueinput
	showdialogue("Alright, that covers the basics for now, lil kit; let's play this board out so you can get the hang of it. Then, you can meet me after the game to talk about playing at different tables.")
	await continueinput
	hidedialoguestuff()
	GlobalStuff.hideinventory = false
	GlobalStuff.startgame = true
	GlobalStuff.tutorial2 = true
	await tutorialgamewon
	get_tree().change_scene_to_file("res://Scenes/Choosewhattable.tscn")
	
func tutorialchoosewhattable():
	showdialoguestuf()
	showdialogue("Well done, that's your first binGO of many to come.")
	await continueinput
	showdialogue("Alright, we are finally ready to move on to a real table; now you will be playing against opponents, and your goal is to get bingo before them. Each opponent who finishes their board before you halves your reward for winning.")
	await continueinput
	showdialogue("Each table is different, but there are three key factors when deciding what table to play at. The first is the cost of entry; this is how much you have to pay in order to have a seat at the table.")
	await continueinput
	showdialogue("The next important factor is the multiplier; this is how much money you make on a win based on the cost for entry. As the first table has no entry fee, it has a flat reward of $100. The multipliers make the more expensive tables much more PURRRRRofitable.")
	await continueinput
	showdialogue("The final factor is how many opponents you will face, more rewarding tables have more enemies which makes them more risky and much more intense, remember the more opponents that finish before you, the more your rewards decrease.")
	await continueinput
	showdialogue("If you want to change tables simply click the arrows next to the table choice button. Currently we have no money so let's enter the first table with no entry fee.")
	await continueinput
	hidedialoguestuff()
	await clickedtableone

func shopdialoguetutorial():
	GlobalStuff.hideinventory = true
	showdialoguestuf()
	showdialogue("Well then, this is the final stop before hitting the boards, here we PURRRRchase PURRRRoducts that give us a winning edge against our opponents. To get you started, i will give you 200 gold. Spend it on abilities to help you get through your first match.")
	GlobalStuff.moneyowned = 400
	await continueinput
	showdialogue("Alright, I'm leaving everything to you now, lil kit; make it to the top and make some serious cash. When you're ready to play, click that door behind the shop.")
	await continueinput
	hidedialoguestuff()
	GlobalStuff.tutorial = false
	GlobalStuff.tutorial2 = false
	GlobalStuff.tutorial3 = false
	GlobalStuff.tutorial4 = false
	GlobalStuff.hideinventory = false
	GlobalStuff.gameover = false
	pass


func hidedialoguestuff():
	$CanvasLayer/MarginContainer2/Button.disabled = true
	$CanvasLayer/MarginContainer.visible = false
	$CanvasLayer/MarginContainer2.visible = false
	$CanvasLayer/TextureRect.visible = false
	
func showdialoguestuf():
	$CanvasLayer/MarginContainer2/Button.disabled = false
	$CanvasLayer/MarginContainer.visible = true
	$CanvasLayer/MarginContainer2.visible = true
	$CanvasLayer/TextureRect.visible = true

func showdialogue(dialogue_text: String):
	text.visible_characters = 0
	text.text = dialogue_text
	current_tween = create_tween()
	current_tween.tween_property(text, "visible_characters", text.get_total_character_count(), textspeed)

# Called every frame. 'delta' is the elapsed time since the previous frame.

func exampledialoguechange():
	showdialogue("You put text in here, it will then be set to the text of the Label")
	pass
	
func examplepfpchange():
	imgholder.texture = friendlycatpfp
	# imgholder refers to the texture rect that the img is applied to
	# friendlycatpfp is what you change the image to, this is set at the top
	pass


func _on_button_pressed() -> void:
	clickedtableone.emit()
	if text.visible_characters >= text.get_total_character_count():
		checkforskip = 1
	checkforskip = checkforskip + 1
	if checkforskip == 2:
		checkforskip = 0
		continueinput.emit()
	else:
		if current_tween:
			current_tween.kill()
			text.visible_characters = text.get_total_character_count()

func _process(delta: float) -> void:
	if GlobalStuff.usedthunderfortutorial == true:
		usedthunderitem.emit()
		GlobalStuff.usedthunderfortutorial = false
	if GlobalStuff.gameover == true:
		tutorialgamewon.emit()
	pass
	if GlobalStuff.tutorial == true:
		GlobalStuff.tutorial = false
		runtutorial()
	if GlobalStuff.tutorial3 == true:
		GlobalStuff.tutorial3 = false
		tutorialchoosewhattable()
func runshop():
	if shoptutorialrunning == false and GlobalStuff.mafiagame == false:
		showdialoguestuf()
		imgholder.texture = shopcatpfp
		GlobalStuff.hideinventory = true
		showdialogue("What you lookin to buy lil kit?")
		await continueinput
		imgholder = friendlycatpfp
		GlobalStuff.hideinventory = false
		hidedialoguestuff()
func runselecttable():
	if GlobalStuff.tutorial3 == false:
		showdialoguestuf()
		showdialogue("Alright lil kit, what table will you be playing at, remember to have some money leftover for the shop.")
		await continueinput
		hidedialoguestuff()
		pass
		
func checkscenedialogue():
	if GlobalStuff.selecttable == true:
		GlobalStuff.selecttable = false
		runselecttable()
	if GlobalStuff.shopactive == true:
		GlobalStuff.shopactive = false
		runshop()


	if callexampledialoguechange == true:
		# basically change this to call(whatever the dialogue is called)
		exampledialoguechange()
		# calls whatever dialogue change u want.
		# same ordeal if u wanna change the image
	pass
