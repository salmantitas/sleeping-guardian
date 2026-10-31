@tool

class_name CameraTriggerImmediate
extends CameraTrigger

@export var zoom_enter : float = 1
@export var reset_zoom_on_exit : bool = true

var original_zoom : float = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_2d = get_node_or_null("Area2D")
	
	while not area_2d:
		await get_tree().process_frame
	
	super()

func _player_entered(_n : Node2D) -> void:
	original_offset = CameraController.original_offset
	original_zoom = CameraController.camera.zoom.x
	CameraController.tween_offset(camera_offset)
	CameraController.tween_zoom(zoom_enter)

func _player_exited(_n : Node2D) -> void:
	#player_inside = false
	if reset_offset_on_exit:
		CameraController.tween_offset(original_offset)
		original_offset = Vector2.ZERO
	
	if reset_zoom_on_exit:
		CameraController.tween_zoom(original_zoom)
		original_zoom = 1
