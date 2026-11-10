@tool
class_name CutsceneActionPlayerJump extends CutsceneAction

@export var jump_velocity : float = 250

@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
@export_range(10, 1000, 1, "px/s") var move_speed : float = 1000
@export var animation_speed_factor : float = 40

@export var wait_frames : int = 20
@export var mask_reactivation_distance : float = 10

var player : Player
var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO
var distance_to_target : float = 0

func _ready() -> void:
	while not player:
		await get_tree().process_frame
		player = GameData.player
	target_location = global_position

func _physics_process(_delta: float) -> void:
	if not player:
		return
		
	if player.velocity.y <= 0:
		return
	
	#var a = npc.get_collision_mask_value(2)
	if player.get_collision_mask_value(2) == true:
		return
	elif calculate_distance_to_target() <= mask_reactivation_distance:
		player.set_collision_mask_value(2, true)

func play() -> void:
	if player:
		player.process_mode = Node.PROCESS_MODE_ALWAYS
		get_move_direction()
		
		player.direction = move_direction
		player.update_direction()
		
		# todo: Jump animations
		player.animation_player.play("jump")
		player.animation_player.pause()
		player.set_collision_mask_value(2, false)
		#npc.animation_player.speed_scale = move_speed / animation_speed_factor
		
		do_jump()
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(player, "global_position:x", target_location.x, move_duration)
		
		
		tween.tween_callback(_on_tween_finished)
		
	else:
		finished.emit()

func get_move_direction() -> void:
	if player:
		move_direction = player.global_position.direction_to( target_location )

func calculate_distance_to_target() -> float:
	return Utility.distance_to_target_y(player.global_position, target_location)

func do_jump() -> void:
	player.velocity.y = -jump_velocity

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.BLUE)
		draw_circle( Vector2.ZERO, 10, Color(0, 0,1,0.5), false, 1.0 )

func _on_tween_finished() -> void:
	player.velocity.y = player.get_gravity().y
	
	for i in wait_frames:
		await get_tree().process_frame
		
	player.process_mode = Node.PROCESS_MODE_INHERIT
	
	#npc.do_behavior = true
	#npc.state = "idle"
	#npc.animation_player.speed_scale = 1
	#npc.do_behavior_enabled.emit()
	#npc.update_animation()
	#npc.process_mode = Node.PROCESS_MODE_INHERIT
	
	finished.emit()
	process_mode = Node.PROCESS_MODE_DISABLED
	#queue_free()
