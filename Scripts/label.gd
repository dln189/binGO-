extends Label

var rng = RandomNumberGenerator.new()
var colom
var call
var called = []
var calledvers2 = []
var callednumbers = [0]
var check1 = 0
var check2 = 0
var check3 = 0
var check4 = 0
var check5 = 0
var totalchecks = 0
var active = true

func _process(delta) -> void:
	pass

func freeze() -> void:
	print("freeze")
	active = false
	await get_tree().create_timer(5).timeout
	active = true
	
func _on_timer_timeout() -> void:
	if active == true:
		if totalchecks <5:
			if totalchecks == 5:
				print("All numbers have been called!")
				active = false
			call = rng.randi_range(1, 75)
			if called.has(call):
				_on_timer_timeout()
			else:
				if call <= 15:
					check1 = check1 + 1
					if check1 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"B"
					LabelGlobal.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
				elif call <= 30:
					check2 = check2 + 1
					if check2 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"I"
					LabelGlobal.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
				elif call <= 45:
					check3 = check3 + 1
					if check3 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"N"
					LabelGlobal.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
				elif call <= 60:
					check4 = check4 + 1
					if check4 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"G"
					LabelGlobal.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
				elif call <= 75:
					check5 = check5 + 1
					if check5 == 15:
						totalchecks = totalchecks + 1
					text = str(call)+"O"
					LabelGlobal.callednumbers.append(call)
					called.append(call)
					calledvers2.append(text)
				else: 
					print("something went wrong, invalid call number")
	else:
		pass
