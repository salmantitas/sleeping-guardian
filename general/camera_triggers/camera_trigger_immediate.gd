@tool

class_name CameraTriggerImmediate
extends Node2D

@export var zoom_enter : float = 1
#@export var zoom_exit : float = 2
@export var reset_zoom_on_exit : bool = true

var original_zoom : float = 1

@export var camera_offset : Vector2 = Vector2(0,0)
@export var reset_offset_on_exit : bool = true

var original_offset : Vector2 = Vector2(0,0)
var player_inside : bool = false

var area_2d: Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#apply_area_settings()
	#
	#if Engine.is_editor_hint():
		#return
	
	area_2d = get_node_or_null("Area2D")
	
	while not area_2d:
		await get_tree().process_frame
	
	area_2d.body_entered.connect(_player_entered)
	area_2d.body_exited.connect(_player_exited)

## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(_delta: float) -> void:
	#if not player_inside:
		#return
	#
	#var player_pos_center : Vector2 = GameData.player.global_position + Vector2(0, -6)
	#
	#var ratio : float = 0
	#
	#if horizontal:
		#if player_pos_center.x < box_left_or_top:
			#return
		#elif player_pos_center.x > box_right_or_bottom:
			#return	
		#ratio = (player_pos_center.x - box_left_or_top) / length
		#
	#else:
		#if player_pos_center.y < box_left_or_top:
			#return
		#elif player_pos_center.y > box_right_or_bottom:
			#return
		#ratio = (player_pos_center.y - box_left_or_top) / length
		#
	#var final_zoom : float = zoom_left + (zoom_right - zoom_left) * ratio
	#CameraController.set_zoom(final_zoom)
#
#func apply_area_settings() -> void:
	## In case the node has not been assigned an Area2D
	#area_2d = get_node_or_null("Area2D")
	#if not area_2d:
		#return
	#
	#collision_shape_2d = get_node_or_null("Area2D/CollisionShape2D")
	#rect = collision_shape_2d.shape as RectangleShape2D
	#
	#if horizontal:
		#area_2d.scale.x = size
		#area_2d.scale.y = 1
		#length = rect.size.x * size
		#
		#box_left_or_top = global_position.x - length/2
		#box_right_or_bottom = global_position.x + length/2
	#else:
		#area_2d.scale.x = 1
		#area_2d.scale.y = size
		#length = rect.size.y * size
		#
		#box_left_or_top = global_position.y - length/2
		#box_right_or_bottom = global_position.y + length/2

func _player_entered(_n : Node2D) -> void:
	original_offset = CameraController.original_offset
	original_zoom = CameraController.camera.zoom.x
	
	#player_inside = true
	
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
