@tool
class_name CutsceneActionEnemyJump extends CutsceneAction

enum Method {DURATION, SPEED}

@export var timing_method : Method = Method.SPEED
@export var enemy : Enemy
@export var jump_velocity : float = 100
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
@export_range(10, 1000, 1, "px/s") var move_speed : float = 100
@export var animation_speed_factor : float = 40

@export var start_anim_name : String
@export var loop : bool = false
@export var end_anim_name : String

var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO
var distance_to_target : float = 0

func _ready() -> void:
	target_location = global_position
	

func play() -> void:
	if enemy:
		enemy.set_collision_mask_value(1, false)
		if enemy.blackboard:
			enemy.blackboard.set_can_decide(false)
		enemy.process_mode = Node.PROCESS_MODE_ALWAYS
		distance_to_target = Utility.distance_to_target_x(enemy.global_position, target_location)
		get_move_direction()
				
		if timing_method == Method.SPEED:
			move_duration = distance_to_target / move_speed
		else:
			move_speed = distance_to_target / move_duration
		
		if enemy.blackboard:
			enemy.blackboard.dir = move_direction.x
		else:
			enemy.change_direction(move_direction.x)
		enemy.animation.play(start_anim_name if start_anim_name else "jump")
		
		if loop:
			enemy.animation.get_animation(start_anim_name).loop_mode = Animation.LOOP_LINEAR
		
		#enemy.animation.speed_scale = move_speed / animation_speed_factor
		
		do_jump()
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(enemy, "global_position:x", target_location.x, move_duration)
		
		tween.tween_callback(_on_tween_finished)
		
		await get_tree().create_timer(move_duration - 0.05).timeout
		enemy.set_collision_mask_value(1, true)
		
	else:
		finished.emit()

func get_move_direction() -> void:
	if enemy:
		move_direction = enemy.global_position.direction_to( target_location )

func do_jump() -> void:
	enemy.velocity.y = -jump_velocity

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.RED)
		draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )

func _on_tween_finished() -> void:
	enemy.animation.play(end_anim_name if end_anim_name else "idle")
	enemy.animation.speed_scale = 1
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	if enemy.blackboard:
		enemy.blackboard.set_can_decide(true)
	finished.emit()
