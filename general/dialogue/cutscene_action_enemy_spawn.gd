@tool
class_name CutsceneActionEnemySpawn extends CutsceneAction

@export var enemy_path : String
@export var enemy_root : Node2D

#enum Method {DURATION, SPEED, FUNCTION}
#
#@export var timing_method : Method = Method.DURATION
#@export var object_to_move : Node2D
#@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
#@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
#@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
#@export_range(10, 1000, 1, "px/s") var move_speed : float = 1000
#@export var animation_speed_factor : float = 40
#
var target_location : Vector2 = Vector2.ZERO
#var move_direction : Vector2 = Vector2.ZERO
#var distance_to_target : float = 0

func _ready() -> void:
	target_location = global_position

func play() -> void:
	if enemy_path != "":
		
		var enemy : Enemy = load(enemy_path).instantiate()
		enemy.global_position = target_location
		enemy_root.add_child(enemy)
	
	await get_tree().physics_frame
	finished.emit()
	#if object_to_move:
		#object_to_move.process_mode = Node.PROCESS_MODE_ALWAYS
		#distance_to_target = calculate_distance_to_target()
		#get_move_direction()
		#
		#if timing_method == Method.FUNCTION:
			#if object_to_move is NPC:
				#var npc : NPC = object_to_move
				#
				#npc.interaction_finished_override = func():
					#npc.do_behavior = false
					#npc.state = "walk"
					#npc.direction = move_direction
					#npc.update_direction(npc.global_position + move_direction)
					#npc.update_animation()
					#npc.animation_player.speed_scale = move_speed / animation_speed_factor
					#npc.velocity.x = move_speed * move_direction.x
				#
			##object_to_move.process_mode = Node.PROCESS_MODE_INHERIT
			#
			#target_location = object_to_move.global_position
			#
			#var tween : Tween = create_tween()
			#tween.set_ease(easing_method)
			#tween.set_trans(transition_type)
			#tween.tween_property(object_to_move, "global_position:x", target_location.x, move_duration)
			#
			#tween.tween_callback(_on_tween_finished_2)
			#
			#return
		#
		#if timing_method == Method.SPEED:
			#move_duration = distance_to_target / move_speed
		#else:
			#move_speed = distance_to_target / move_duration
		#
		#if object_to_move is NPC:
			#var npc : NPC = object_to_move
			#npc.do_behavior = false
			#npc.state = "walk"
			#npc.direction = move_direction
			#npc.update_direction(target_location)
			#npc.update_animation()
			#npc.animation_player.speed_scale = move_speed / animation_speed_factor
		#
		#var tween : Tween = create_tween()
		#tween.set_ease(easing_method)
		#tween.set_trans(transition_type)
		#tween.tween_property(object_to_move, "global_position:x", target_location.x, move_duration)
		#
		#tween.tween_callback(_on_tween_finished)
		#
	#else:
		#finished.emit()

#func get_move_direction() -> void:
	#if object_to_move:
		#move_direction = object_to_move.global_position.direction_to( target_location )
#
#func calculate_distance_to_target() -> float:
	#return object_to_move.global_position.distance_to(target_location)
#
func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.RED)
		draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )

#func _on_tween_finished() -> void:
	#object_to_move.process_mode = Node.PROCESS_MODE_INHERIT
	#
	#if object_to_move is NPC:
			#var npc : NPC = object_to_move
			#npc.do_behavior = true
			#npc.state = "idle"
			#npc.animation_player.speed_scale = 1
			#npc.do_behavior_enabled.emit()
			#npc.update_animation()
			#npc.process_mode = Node.PROCESS_MODE_INHERIT
			#
	#finished.emit()
#
#func _on_tween_finished_2() -> void:
	#object_to_move.process_mode = Node.PROCESS_MODE_INHERIT			
	#finished.emit()
	#
	#if object_to_move is NPC:
		#var npc : NPC = object_to_move
		#
		#var name_parent : String = get_parent().name
		#var npc_child = npc.get_node(name_parent)
		#
		#if npc_child == null:
			#npc.interaction_finished_override.call()
