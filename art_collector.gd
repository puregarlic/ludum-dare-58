class_name ArtCollector extends Node2D

func _ready() -> void:
	$ArtCollectorAnimations.set_frame(randi_range(0, 16))

func normal_paddle():
	$ArtCollectorAnimations.play("NormalPaddle")
	$ArtCollectorAnimations.play("Idle")

func critical_paddle():
	$ArtCollectorAnimations.play("CriticalPaddle")
	$ArtCollectorAnimations.play("Idle")
