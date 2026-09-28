@tool

class_name CameraTrigger
extends Node2D

@export var zoom_left : float = 2
@export var zoom_right : float = 1

@export_range(2,12,1, "or_greater") var size: int = 2 :
	set(value) :
		size = value
		apply_area_settings()

@onready var area_2d: Area2D = $Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	apply_area_settings()
	
	if Engine.is_editor_hint():
		return
	
	area_2d.body_entered.connect(_player_entered)
	area_2d.body_exited.connect(_player_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func apply_area_settings() -> void:
	# In case the node has not been assigned an Area2D
	area_2d = get_node_or_null("Area2D")
	if not area_2d:
		return
		
	area_2d.scale.x = size

func _player_entered(_n : Node2D) -> void:
	CameraController.set_zoom(zoom_left)

func _player_exited(_n : Node2D) -> void:
	CameraController.set_zoom(zoom_right)
