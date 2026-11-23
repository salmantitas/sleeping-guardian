@tool
class_name CutsceneActionJump extends CutsceneAction

@export var jump_velocity : float = 250

#enum Method {DURATION, SPEED}

#@export var timing_method : Method = Method.DURATION
@export var character : CharacterBody2D
@export var state_name : String
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
@export_range(10, 1000, 1, "px/s") var move_speed : float = 1000
@export var animation_speed_factor : float = 40

@export var wait_frames : int = 20
@export var mask_reactivation_distance : float = 10

var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO
var distance_to_target : float = 0

func _ready() -> void:
	target_location = global_position

func _physics_process(_delta: float) -> void:
	if character.velocity.y <= 0:
		return
	
	##var a = npc.get_collision_mask_value(2)
	#if npc.get_collision_mask_value(2) == true:
		#return
	#elif calculate_distance_to_target() <= mask_reactivation_distance:
		#npc.set_collision_mask_value(2, true)

func play() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	if character:
		character.process_mode = Node.PROCESS_MODE_ALWAYS
		#distance_to_target = calculate_distance_to_target()
		#get_move_direction()
		
		#if timing_method == Method.SPEED:
			#move_duration = distance_to_target / move_speed
		#else:
			#move_speed = distance_to_target / move_duration
		
		character.state = state_name if state_name else "jump"
		#character.direction = move_direction
		character.update_direction(target_location)
		character.update_animation()
		#npc.set_collision_mask_value(2, false)
		#npc.animation_player.speed_scale = move_speed / animation_speed_factor
		
		do_jump()
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(character, "global_position:x", target_location.x, move_duration)
		
		
		tween.tween_callback(_on_tween_finished)
		
	else:
		finished.emit()

#func get_move_direction() -> void:
	#if character:
		#move_direction = character.global_position.direction_to( target_location )

#func calculate_distance_to_target() -> float:
	#return abs(npc.global_position.y - target_location.y)

func do_jump() -> void:
	character.velocity.y = -jump_velocity

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.RED)
		draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )

func _on_tween_finished() -> void:
	character.velocity.y = character.get_gravity().y
	
	for i in wait_frames:
		await get_tree().process_frame
		
	character.process_mode = Node.PROCESS_MODE_INHERIT
	
	#npc.do_behavior = true
	character.state = "idle"
	#npc.animation_player.speed_scale = 1
	#npc.do_behavior_enabled.emit()
	character.update_animation()
	character.process_mode = Node.PROCESS_MODE_INHERIT
	
	finished.emit()
	process_mode = Node.PROCESS_MODE_DISABLED
	#queue_free()
