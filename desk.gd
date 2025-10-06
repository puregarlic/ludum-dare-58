class_name Desk extends Control

@export var numpad: Numpad
@export var game_manager: GameManager
@export var turn_manager: TurnManager
@export var audience_manager: AudienceManager
@export var gavel: Gavel
@export var bark: Bark

func _ready() -> void:
	numpad.turn_manager = turn_manager
	numpad.game_manager = game_manager
	numpad.audience_manager = audience_manager
	bark.turn_manager = turn_manager
