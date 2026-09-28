extends Node

var camera: Camera2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Camera controller ready")
	SignalBus.camera_limit_updated.connect(_on_camera_limit_update)

func set_camera(camera_2d : Camera2D) -> void:
	camera = camera_2d

func set_zoom(value : float, time: float = 1) -> void:
	camera.zoom = Vector2(value, value)

func _on_camera_limit_update(camera : Camera2D) -> void:
	return 
	var camera_size : Vector2 = get_viewport().get_visible_rect().size
	var camera_limit : Vector2 = Vector2(camera.limit_right - camera.limit_left, camera.limit_top - camera.limit_bottom)
	
	var new_scale : float = camera_size.x / camera_limit.x 
	
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera, "zoom", Vector2(new_scale, new_scale), 1)
	
	print(camera_size, camera_limit, new_scale)
