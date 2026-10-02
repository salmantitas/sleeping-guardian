@tool

class_name NPCBehaviorWanderAround
extends NPCBehaviorWander

@export var return_time : float = 5
@export var return_speed : float = 60
@onready var return_timer: Timer = $ReturnTimer

var returning : bool = false

func _ready() -> void:
	super()
	return_timer.wait_time = return_time
	return_timer.timeout.connect(_return_to_origin)
	return_timer.start()

func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	
	if abs( global_position.distance_to(original_position)) > wander_range:
		var dir_to_area : Vector2 = direction_to(original_position)
		npc.direction = dir_to_area
		npc.velocity = wander_speed * dir_to_area
		npc.update_direction( global_position + npc.direction)
	
	if returning:
		
		if abs(  global_position.distance_to(original_position)) < 8:
			print("Returned")
			returning = false
			return_timer.start()
			start()
			return
	
	#if abs( global_position.distance_to(original_position)) > wander_range:
		#npc.velocity *= -1
		#npc.direction *= -1
		#npc.update_direction( global_position + npc.direction)
	
func _return_to_origin() -> void:
	if Engine.is_editor_hint():
		return
	
	print("Returning")
	# RETURN PHASE
	returning = true
	npc.state = "walk"
	var _direction : Vector2 = direction_to(original_position)
	npc.direction = _direction
	npc.velocity = return_speed * _direction
	npc.update_direction( global_position + _direction)
	npc.update_animation()
