@tool

class_name Interactible
extends Node2D

@export_range(1,12,1, "or_greater") var width: int = 2 :
	set(value) :
		width = value
		apply_area_settings()
	
@export_range(1,12,1, "or_greater") var height: int = 2 :
	set(value) :
		height = value
		apply_area_settings()

func _ready() -> void:
	if Engine.is_editor_hint():
		apply_area_settings()
		return
		
	apply_area_settings()
	
@onready var area_2d: Area2D = $Area2D

func apply_area_settings() -> void:
	# In case the node has not been assigned an Area2D
	area_2d = get_node_or_null("Area2D")
	if not area_2d:
		return
	
	area_2d.scale.y = height
	area_2d.scale.x = width
