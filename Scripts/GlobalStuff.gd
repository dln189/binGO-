extends Node
signal flash_requested
signal inventory_changed
var gameover = false
var checkforbuy = false
var active = false
var callednumbers = [0]
var numberofwinningopponents = 0
var doublescore = false
var halfscore = false
var tutorial = true
var tutorial2 = false
var tutorial3 = false
var tutorial4 = false

var startingspeed = 2
var maxspeed = 1

var enemycalledbingo = false
var startgame = false
var hideinventory = false
var dialogueactive = false
var usedthunderfortutorial = false
var checkforwhattobuy = ""
var mainbasemulti:float = 0.0
@export var moneyowned = 0
var balltext = ""
var ballcolor = ""
var tablename = ""
var numberofops = 0
var reward = 0
var selecttable = false
var numofbingo = 0
var shoptutorialdone = false
var mafiagame = false
var shopactive = false
var inv = ["colom check", "colom check", "colom check", "row check", "row check", "row check", "freeze", "freeze", "slow"]
var wongame = false
var lostgame = false
var newcheckformafia = false

func _ready() -> void:
	enemycalledbingo = false
func _process(delta) -> void:
	
	pass

func activecheckforbuy() -> void:
	checkforbuy = true

func deactivecheckforbuy() -> void:
	checkforbuy = false
	checkforwhattobuy = ""
#
#func buy_powerup(id: String) -> void:
	#checkforwhattobuy = id
	#checkforbuy = true
	#inv.append(id)
	#print(inv)


func buy_powerup(id: String) -> void:
	inv.append(id)
	inventory_changed.emit()
	
func remove_powerup(id: String) -> void:
	inv.erase(id)
	inventory_changed.emit()
