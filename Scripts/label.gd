extends Label

var rng = RandomNumberGenerator.new()
var colom
var call
var called = []
var calledvers2 = []
var check1 = 0
var check2 = 0
var check3 = 0
var check4 = 0
var check5 = 0
var totalchecks = 0
var change = false
var changenum = 0
var slow = false
var wait = false
@onready var timer = $"Call cooldown"

func _slow() -> void:
	slow = true
	
func _ready() -> void:
	GlobalStuff.ballcolor = ""
	GlobalStuff.balltext = ""
	called.clear()
	print(called)
	calledvers2.clear()
	print(calledvers2)
	GlobalStuff.callednumbers.clear()
	GlobalStuff.callednumbers.append(0)

func freeze() -> void:
	print("freeze")
	GlobalStuff.active = false
	await get_tree().create_timer(5).timeout
	GlobalStuff.active = true

func changecall(num) -> void:
	change = true
	changenum = num
	await get_tree().create_timer(2).timeout
	change = false



func _on_timer_timeout() -> void:
	if slow == false:
		if wait == false:
			_call()
	if slow == true and wait == false:
		wait = true
		for i in range(5):
			await get_tree().create_timer(3).timeout
			_call()
		wait = false
		slow = false

func _call() -> void:
	if timer.wait_time >= 1.5:
		timer.wait_time -= .01
	if GlobalStuff.active == true:
		if change == false:
			#if totalchecks <5:
				#if totalchecks == 5:
					#print("All numbers have been called!")
					#GlobalStuff.active = false
			call = rng.randi_range(1, 75)
			if call <= 15:
					check1 = check1 + 1
					if check1 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"B"
					GlobalStuff.balltext = text
					GlobalStuff.ballcolor = "blue"
					GlobalStuff.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
			elif call <= 30:
					check2 = check2 + 1
					if check2 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"I"
					GlobalStuff.balltext = text
					GlobalStuff.ballcolor = "red"
					GlobalStuff.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
			elif call <= 45:
					check3 = check3 + 1
					if check3 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"N"
					GlobalStuff.balltext = text
					GlobalStuff.ballcolor = "yellow"
					GlobalStuff.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
			elif call <= 60:
					check4 = check4 + 1
					if check4 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"G"
					GlobalStuff.balltext = text
					GlobalStuff.ballcolor = "green"
					GlobalStuff.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
			elif call <= 75:
					check5 = check5 + 1
					if check5 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"O"
					GlobalStuff.balltext = text
					GlobalStuff.ballcolor = "orange"
					GlobalStuff.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
			else: 
					print("something went wrong, invalid call number")
		if change == true:
			text = str(changenum)+"..."
			GlobalStuff.balltext = text
			GlobalStuff.ballcolor = "orange"
			GlobalStuff.callednumbers.append(changenum)
	else:
		pass


func _on_call_cooldown_timeout() -> void:
	_on_timer_timeout()
