@tool
extends Node2D
class_name Painting


@export_tool_button('Randomize', 'RandomNumberGenerator') var randomize_action = randomize


func randomize(rng_seed := randi()) -> void:
	%Noise.rng_seed = rng_seed
