@tool
class_name CutsceneActionNPCMove extends CutsceneAction

enum Method {DURATION, SPEED, FUNCTION}

@export var timing_method : Method = Method.SPEED
@export var object_to_move : Node2D
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
@export_range(10, 1000, 1, "px/s") var move_speed : float = 90

@export var animation_speed_factor : float = 40
@export var scale_animation_with_movement : bool = true
@export var anim_name : String = "walk"
@export_enum("none", "left", "right") var finished_direction : String = "none"  

var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO
var distance_to_target : float = 0

func _ready() -> void:
	target_location = global_position

func play() -> void:
	if object_to_move:
		if await_finished:
			object_to_move.process_mode = Node.PROCESS_MODE_ALWAYS
		distance_to_target = calculate_distance_to_target()
		get_move_direction()
		
		var anim_speed_scale : float = 1
		
		if scale_animation_with_movement:
			anim_speed_scale = move_speed / animation_speed_factor
		
		if timing_method == Method.FUNCTION:
			if object_to_move is NPC:
				var npc : NPC = object_to_move
				
				npc.interaction_finished_override = func():
					npc.do_behavior = false
					npc.state = "walk"
					npc.direction = move_direction
					npc.update_direction(npc.global_position + move_direction)
					npc.update_animation(anim_name)
					npc.animation_player.speed_scale = anim_speed_scale
					npc.velocity.x = move_speed * move_direction.x
				
			#object_to_move.process_mode = Node.PROCESS_MODE_INHERIT
			
			target_location = object_to_move.global_position
			
			var tween : Tween = create_tween()
			tween.set_ease(easing_method)
			tween.set_trans(transition_type)
			tween.tween_property(object_to_move, "global_position:x", target_location.x, move_duration)
			
			tween.tween_callback(_on_tween_finished_2)
			
			return
		
		if timing_method == Method.SPEED:
			move_duration = distance_to_target / move_speed
		else:
			move_speed = distance_to_target / move_duration
		
		if object_to_move is NPC:
			var npc : NPC = object_to_move
			npc.do_behavior = false
			npc.state = "walk"
			npc.direction = move_direction
			npc.update_direction(target_location)
			npc.update_animation(anim_name)
			npc.animation_player.speed_scale = anim_speed_scale
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(object_to_move, "global_position:x", target_location.x, move_duration)
		
		if await_finished:
			tween.tween_callback(_on_tween_finished)
		else:
			await get_tree().process_frame
			finished.emit()
			await get_tree().create_timer(move_duration).timeout
			reset_object()
	else:
		finished.emit()

func get_move_direction() -> void:
	if object_to_move:
		move_direction = object_to_move.global_position.direction_to( target_location )

func calculate_distance_to_target() -> float:
	return object_to_move.global_position.distance_to(target_location)

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.RED)
		draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )

func _on_tween_finished() -> void:
	if object_to_move:
		reset_object()
	
	finished.emit()

func reset_object() -> void:
	if object_to_move is NPC:
		var npc : NPC = object_to_move
		npc.do_behavior = true
		npc.state = "idle"
		anim_name = "idle"
		npc.animation_player.speed_scale = 1
		npc.do_behavior_enabled.emit()
		
		if finished_direction != "none":
			npc.update_direction(npc.global_position + get_facing_direction())
		
		npc.update_animation(anim_name)
		for i in 2:
			await get_tree().process_frame
	object_to_move.process_mode = Node.PROCESS_MODE_INHERIT
	
	
func _on_tween_finished_2() -> void:
	object_to_move.process_mode = Node.PROCESS_MODE_INHERIT	
	finished.emit()
	
	if object_to_move is NPC:
		var npc : NPC = object_to_move
		
		var name_parent : String = get_parent().name
		var npc_child = npc.get_node(name_parent)
		
		if npc_child == null:
			npc.interaction_finished_override.call()

func get_facing_direction() -> Vector2:
	match finished_direction:
		"left":
			return Vector2.LEFT
		"right":
			return Vector2.RIGHT
		_:
			return Vector2.LEFT
