@tool

class_name LevelTransition
extends Node2D

enum SIDE {LEFT, RIGHT, TOP, BOTTOM}

@export_range(2,12,1, "or_greater") var size: int = 2 :
	set(value) :
		size = value
		apply_area_settings()

#@export var location : SIDE = SIDE.LEFT :
	#set(value) :
		#location = value
		#apply_area_settings()

@export_file("*.tscn") var target_level : String = ""
@export var target_area_name : String = "LevelTransition"

@onready var area_2d: Area2D = $Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint():
		apply_area_settings()
		return
		
	apply_area_settings()
	_on_load_scene_finished()

func apply_area_settings() -> void:
	# In case the node has not been assigned an Area2D
	area_2d = get_node_or_null("Area2D")
	if not area_2d:
		return
	
	area_2d.scale.y = size
	#
			#
	#if location == SIDE.LEFT or location == SIDE.RIGHT:
		#area_2d.scale.y = size
		#if location == SIDE.LEFT:
			#area_2d.scale.x = -1
		#else:
			#area_2d.scale.x = 1
	#elif location == SIDE.TOP or location == SIDE.BOTTOM:
		#area_2d.scale.x = size
		#if location == SIDE.TOP:
			#area_2d.scale.y = 1
		#else:
			#area_2d.scale.y = -1

func _on_load_scene_finished() -> void:
	area_2d.monitoring = false
	area_2d.body_entered.connect(_on_player_entered)
	
	# Enable collision detection after 2 physics frames
	await get_tree().physics_frame
	await get_tree().physics_frame
	
	area_2d.monitoring = true

func _on_player_entered(_n : Node2D) -> void:
	SceneManager.transition_scene(target_level, target_area_name, get_offset(_n), "top")

func get_offset( player : Node2D ) -> Vector2:
	# todo
	
	return Vector2.ZERO

#func get_transition_direction() -> String:
	## todo
	#
	#return "top"
