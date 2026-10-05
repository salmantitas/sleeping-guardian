@tool

class_name NPCBehaviorWander
extends NPCBehavior

const DIRECTIONS = [Vector2.LEFT, Vector2.RIGHT]

@export var wander_range : int = 64 : set = _set_wander_range
@export var wander_speed : float = 50.0
@export var wander_duration : float = 1
@export var idle_duration : float = 1

var original_position : Vector2

func _ready() -> void:
	if Engine.is_editor_hint():
		return
		
	super()
	$CollisionShape2D.queue_free()
	original_position = npc.global_position

func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	
	if abs( global_position.distance_to(original_position)) > wander_range:
		var dir_to_area : Vector2 = direction_to(original_position)
		npc.direction = dir_to_area
		npc.velocity = wander_speed * dir_to_area
		npc.update_direction( global_position + npc.direction)
	
func start() -> void:
	if npc.do_behavior == false:
		return
		
	# IDLE PHASE
	set_idle()
	await get_tree().create_timer( randf() * idle_duration + idle_duration * 0.5 ).timeout
	
	# WALK PHASE
	if npc.do_behavior == false:
		return
	npc.state = "walk"
	var _direction : Vector2 = DIRECTIONS[ randi_range(0,1) ]
	
	#if abs( global_position.distance_to(original_position)) > wander_range:
		#var dir_to_area : Vector2 = direction_to(original_position)
		#var best_directions : Array[float]
		#for d in DIRECTIONS:
			#best_directions.append( d.dot( dir_to_area))
			#print(best_directions)
		#_direction = DIRECTIONS [best_directions.find( best_directions.max())]
		#_direction = dir_to_area
	
	npc.direction = _direction
	npc.velocity = wander_speed * _direction
	npc.update_direction( global_position + _direction)
	npc.update_animation()
	await get_tree().create_timer( randf() * wander_duration + wander_duration * 0.5 ).timeout

	# REPEAT
	if npc.do_behavior == false:
		return
	start()
	
func _set_wander_range(value : int) -> void:
	wander_range = value
	$CollisionShape2D.shape.radius = value
