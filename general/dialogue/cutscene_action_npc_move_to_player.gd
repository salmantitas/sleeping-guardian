@tool
class_name CutsceneActionNPCMoveToPlayer extends CutsceneAction

enum Method {DURATION, SPEED, FUNCTION}

@export var timing_method : Method = Method.DURATION
@export var npc : NPC
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
@export_range(10, 1000, 1, "px/s") var move_speed : float = 1000
@export var animation_speed_factor : float = 40

@export var distance_to_player : Vector2 = Vector2(16, 0)

var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO
var distance_to_target : float = 0

#func _ready() -> void:
	#var player : Player = GameData.player
	#
	#while not player:
		#await get_tree().process_frame
		#player = GameData.player
	
	#target_location = player.global_position

func play() -> void:
	if npc:
		npc.process_mode = Node.PROCESS_MODE_ALWAYS
		distance_to_target = calculate_distance_to_target()
		get_move_direction()
		
		#if timing_method == Method.FUNCTION:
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
			#target_location = npc.global_position
			#
			#var final_position : Vector2 = target_location + distance_to_player
			#var tween : Tween = create_tween()
			#tween.set_ease(easing_method)
			#tween.set_trans(transition_type)
			#tween.tween_property(object_to_move, "global_position:x", target_location.x, move_duration)
			#
			#tween.tween_callback(_on_tween_finished_2)
			#
			#return
		
		if timing_method == Method.SPEED:
			move_duration = distance_to_target / move_speed
		else:
			move_speed = distance_to_target / move_duration
		
		npc.do_behavior = false
		npc.state = "walk"
		npc.direction = move_direction
		npc.update_direction(target_location)
		npc.update_animation()
		npc.animation_player.speed_scale = move_speed / animation_speed_factor
		
		target_location = GameData.player.global_position + distance_to_player
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(npc, "global_position", target_location, move_duration)
		
		tween.tween_callback(_on_tween_finished)
		
	else:
		finished.emit()

func get_move_direction() -> void:
	if npc:
		move_direction = npc.global_position.direction_to( target_location )

func calculate_distance_to_target() -> float:
	return npc.global_position.distance_to(target_location)

func _on_tween_finished() -> void:
	npc.process_mode = Node.PROCESS_MODE_INHERIT

	npc.do_behavior = true
	npc.state = "idle"
	npc.animation_player.speed_scale = 1
	npc.do_behavior_enabled.emit()
	npc.update_animation()
	npc.process_mode = Node.PROCESS_MODE_INHERIT
			
	finished.emit()

#func _on_tween_finished_2() -> void:
	#npc.process_mode = Node.PROCESS_MODE_INHERIT			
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
