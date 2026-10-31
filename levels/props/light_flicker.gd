class_name LightFlicker
extends PointLight2D

@export var flicker_intensity : float = 0.1
@export var flicker_frequency : float = 0.2

@onready var background: Sprite2D

var original_energy : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	background = get_node_or_null("Background")
	if background:
		background.queue_free()
	
	if get_parent().energy:
		original_energy = get_parent().energy
	else:
		original_energy = energy
	flicker()


func flicker() -> void:
	var new_value : float = randf_range(1, -1) * flicker_intensity
	energy = original_energy + new_value
	
	await get_tree().create_timer(
		flicker_frequency + randf_range(flicker_frequency * -0.3, flicker_frequency * 0.3)
	).timeout
	
	flicker()
