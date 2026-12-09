extends Node

var gameover = false
var checkforbuy = false
var active = false
var callednumbers = [0]

@export var moneyowned = 200

func _process(delta) -> void:
	pass

func activecheckforbuy() -> void:
	checkforbuy = true

func deactivecheckforbuy() -> void:
	checkforbuy = false
