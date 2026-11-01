@tool

@abstract
class_name CameraTrigger
extends Node2D

const NULL_VECTOR : Vector2 = Vector2(-1000,-1000)

@export var zoom_left : float = 1
@export var zoom_right : float = 2
@export var horizontal : bool = true

@export var camera_offset : Vector2 = NULL_VECTOR
@export var reset_offset_on_exit : bool = true

var original_offset : Vector2 = Vector2(0,0)
var player_inside : bool = false

var area_2d: Area2D
var collision_shape_2d: CollisionShape2D

@export_range(2,12,1, "or_greater") var size: int = 2 :
	set(value) :
		size = value
		apply_area_settings()

var rect : RectangleShape2D

var box_left_or_top : float = 0
var box_right_or_bottom : float = 0

var length : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	apply_area_settings()
	
	if Engine.is_editor_hint():
		return
	
	SignalBus.player_spawned.connect(_on_load_scene_finished)
	
	area_2d.monitoring = false
	area_2d.body_entered.connect(_player_entered)
	area_2d.body_exited.connect(_player_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not player_inside:
		return
	
	var player_pos_center : Vector2 = GameData.player.global_position + Vector2(0, -6)
	
	var ratio : float = 0
	
	if horizontal:
		if player_pos_center.x < box_left_or_top:
			return
		elif player_pos_center.x > box_right_or_bottom:
			return	
		ratio = (player_pos_center.x - box_left_or_top) / length
		
	else:
		if player_pos_center.y < box_left_or_top:
			return
		elif player_pos_center.y > box_right_or_bottom:
			return
		ratio = (player_pos_center.y - box_left_or_top) / length
		
	var final_zoom : float = zoom_left + (zoom_right - zoom_left) * ratio
	CameraController.set_zoom(final_zoom)

func apply_area_settings() -> void:
	# In case the node has not been assigned an Area2D
	area_2d = get_node_or_null("Area2D")
	if not area_2d:
		return
	
	collision_shape_2d = get_node_or_null("Area2D/CollisionShape2D")
	rect = collision_shape_2d.shape as RectangleShape2D
	
	if horizontal:
		area_2d.scale.x = size
		area_2d.scale.y = 1
		length = rect.size.x * size
		
		box_left_or_top = global_position.x - length/2
		box_right_or_bottom = global_position.x + length/2
	else:
		area_2d.scale.x = 1
		area_2d.scale.y = size
		length = rect.size.y * size
		
		box_left_or_top = global_position.y - length/2
		box_right_or_bottom = global_position.y + length/2

func _player_entered(_n : Node2D) -> void:
	player_inside = true
	original_offset = CameraController.original_offset
	print("class: gradient: func : _player_entered")
	CameraController.tween_offset(camera_offset)

func _player_exited(_n : Node2D) -> void:
	player_inside = false
	if reset_offset_on_exit:
		print("class: gradient, func : _player_exited")
		CameraController.tween_offset(original_offset)
		original_offset = Vector2.ZERO

func _on_load_scene_finished() -> void:
	
	## Enable collision detection after 2 physics frames
	#await get_tree().physics_frame
	#await get_tree().physics_frame
	
	area_2d.monitoring = true
