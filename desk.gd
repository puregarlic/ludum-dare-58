class_name Desk extends Control

@export var numpad: Numpad
@export var turn_manager: TurnManager

func _ready() -> void:
	numpad.turn_manager = turn_manager
