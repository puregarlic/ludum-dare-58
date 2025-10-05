class_name TurnManager extends Node2D

@export var turn_timer := 7.0
@export var tts_number_speed = 7.0
@export var tts_sentence_speed = 5.0
@export var tts_volume = 75
@export var tts_pitch = 1.0

@export var desk: Desk
@export var timer: Timer
@export var game_manager: GameManager
@export var audience_manager: AudienceManager

var voices = DisplayServer.tts_get_voices_for_language("en")
var voice_id = voices[0]

func _ready() -> void:
	DisplayServer.tts_speak("Hello, world!", voice_id)
	audience_manager.ask_accepted.connect(_handle_ask_accepted)
	desk.numpad.ask_proposed.connect(_speak_ask_proposed)
	timer.wait_time = turn_timer

func turn_timer_animation():
	pass

func _speak_ask_proposed():
	var speech_variance = randf()
	if speech_variance < 0.45:
		DisplayServer.tts_speak(str(desk.numpad.proposed_ask), voice_id, tts_volume, tts_pitch, tts_number_speed)
	elif speech_variance > 0.45 and speech_variance < 0.65:
		DisplayServer.tts_speak("Do I hear" + str(desk.numpad.proposed_ask), voice_id, tts_volume, tts_pitch, tts_sentence_speed)
	elif speech_variance > 0.65 and speech_variance < 0.8:
		DisplayServer.tts_speak(str(desk.numpad.proposed_ask) + ", anybody?", voice_id, tts_volume, tts_pitch, tts_sentence_speed)
	else:
		DisplayServer.tts_speak("Can I get a" + str(desk.numpad.proposed_ask), voice_id, tts_volume, tts_pitch, tts_sentence_speed)

func _handle_ask_accepted():
	timer.start()
	turn_timer_animation()

func _on_turn_timer_timeout() -> void:
	if game_manager.bidding_open == true:
		game_manager.bidding_open = false
		game_manager.destroy_painting()
		
