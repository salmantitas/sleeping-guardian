@tool

class_name NPCActionStop
extends NPCAction

#@export var jump_velocity : float = 250
#@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
#@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
#
#@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
#
#@export var wait_frames : int = 20
#@export var mask_reactivation_distance : float = 10
#
#var target_location : Vector2 = Vector2.ZERO
#var move_direction : Vector2 = Vector2.ZERO
#var distance_to_target : float = 0

var npc : NPC
@export var face_left : bool = true

#func _ready() -> void:
	#target_location = global_position
		
#func _physics_process(_delta: float) -> void:
	#if not npc:
		#return
		#
	#if npc.velocity.y <= 0:
		#return
	#
	#if npc.get_collision_mask_value(2) == true:
		#return
	#elif Utility.distance_to_target_y(npc.global_position, target_location) <= mask_reactivation_distance:
		#npc.set_collision_mask_value(2, true)
#
#func do_jump() -> void:
	#npc.velocity.y = -jump_velocity

#func _draw() -> void:
	#if Engine.is_editor_hint():
		#draw_circle( Vector2.ZERO, 3, Color.RED)
		#draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )

func play(_npc : NPC) -> void:
	npc = _npc
	
	process_mode = Node.PROCESS_MODE_INHERIT
	
	if not npc:
		#finished.emit()
		return
	
	npc.process_mode = Node.PROCESS_MODE_ALWAYS
	
	npc.velocity = Vector2.ZERO
	
	if face_left:
		npc.direction = Vector2.LEFT
	else:
		npc.direction = Vector2.RIGHT
	
	npc.update_direction(npc.global_position + npc.direction)
	npc.state = "idle"
	npc.update_animation()
	
	process_mode = Node.PROCESS_MODE_INHERIT
	
	#get_move_direction()
		#
		##if timing_method == Method.SPEED:
			##move_duration = distance_to_target / move_speed
		##else:
			##move_speed = distance_to_target / move_duration
		#
	#npc.do_behavior = false
	#npc.state = "jump"
	#npc.direction = move_direction
	#npc.update_direction(target_location)
	#npc.update_animation()
	#npc.set_collision_mask_value(2, false)
	##npc.animation_player.speed_scale = move_speed / animation_speed_factor
	#
	#do_jump()
	#
	#var tween : Tween = create_tween()
	#tween.set_ease(easing_method)
	#tween.set_trans(transition_type)
	#tween.tween_property(npc, "global_position:x", target_location.x, move_duration)
	#
	#
	#tween.tween_callback(_on_tween_finished)

#func _on_tween_finished() -> void:
	#npc.velocity.y = npc.get_gravity().y
	#
	#for i in wait_frames:
		#await get_tree().process_frame
		#
	#npc.process_mode = Node.PROCESS_MODE_INHERIT
	#
	#npc.do_behavior = true
	#npc.state = "idle"
	#npc.animation_player.speed_scale = 1
	#npc.do_behavior_enabled.emit()
	#npc.update_animation()
	#npc.process_mode = Node.PROCESS_MODE_INHERIT
	#
	##finished.emit()
	#process_mode = Node.PROCESS_MODE_DISABLED
	##queue_free()

#func get_move_direction() -> void:
	#if npc:
		#move_direction = npc.global_position.direction_to( target_location )
