@tool

class_name CameraTriggerImmediate
extends CameraTrigger

@export var camera_offset : Vector2 = NULL_VECTOR
@export var reset_offset_on_exit : bool = true

var original_offset : Vector2 = Vector2(0,0)

@export var zoom_enter : float = -1
@export var reset_zoom_on_exit : bool = true

var original_zoom : float = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_2d = get_node_or_null("Area2D")
	
	while not area_2d:
		await get_tree().process_frame
	
	super()

func _player_entered(_n : Node2D) -> void:
	
	if zoom_enter != -1:
	
		original_zoom = CameraController.camera.zoom.x
		CameraController.tween_zoom(zoom_enter)
	
	if camera_offset != NULL_VECTOR:
		
		original_offset = CameraController.original_offset
		CameraController.tween_offset(camera_offset)
	
func _player_exited(_n : Node2D) -> void:
	if reset_zoom_on_exit and zoom_enter != -1:
		CameraController.tween_zoom(original_zoom)
		original_zoom = 1
	
	if camera_offset == NULL_VECTOR:
		return
	
	if reset_offset_on_exit:
		CameraController.tween_offset(original_offset)
		original_offset = Vector2.ZERO
