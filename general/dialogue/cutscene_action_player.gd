@tool
class_name CutsceneActionPlayerMove extends CutsceneAction

enum Method {DURATION, SPEED}

@export var anim_name : String = "walk"
@export_enum("left", "right") var finished_direction : String = "left"  
@export var reset_camera_to_player : bool = true

@export var timing_method : Method = Method.SPEED
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN

@export_range(0, 10, 0.05, "s") var move_duration : float = 0.5
@export_range(10, 1000, 1, "px/s") var move_speed : float = 90
@export var scale_animation_with_movement : bool = true
@export var animation_speed_factor : float = 100

var start_location : Vector2 = Vector2.ZERO
var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO
var distance_to_target : float = 0

var tween : Tween

func _ready() -> void:
	target_location = global_position
	
	tree_exiting.connect(_on_tree_exiting)

func play() -> void:
	var player : Player = GameData.player
	
	start_location = player.global_position
	
	distance_to_target = start_location.distance_to(target_location)
	move_direction = start_location.direction_to(target_location)
	
	player.direction = move_direction
	player.set_direction()
	
	if reset_camera_to_player:
		CameraController.reset_camera_on_player()
	
	if timing_method == Method.SPEED:
		move_duration = distance_to_target / move_speed
	else:
		move_speed = distance_to_target / move_duration
		
	if player._get_move_speed() >= player.walk_speed:
		anim_name = "run"
	player.animation_player.play( anim_name )
	
	if scale_animation_with_movement:
		var anim_speed_scale : float = move_speed / animation_speed_factor
		player.animation_player.speed_scale = anim_speed_scale
		
	if tween:
		tween.kill()
	
	tween = create_tween()
	tween.set_ease(easing_method)
	tween.set_trans(transition_type)
	tween.tween_property(player, "global_position:x", target_location.x, move_duration)
	
	tween.tween_callback(_on_tween_finished)
	#else:
		#await get_tree().process_frame
		#finished.emit()
		#await get_tree().create_timer(move_duration).timeout
		#reset_player()
		
func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.GREEN)
		draw_circle( Vector2.ZERO, 10, Color(0, 1,0,0.5), false, 1.0 )

func _on_tween_finished() -> void:
	reset_player()
	
	finished.emit()

func reset_player() -> void:
	var player : Player = GameData.player
	while not player:
		await get_tree().process_frame
		player = GameData.player
	player.animation_player.speed_scale = 1
	player.direction = get_facing_direction()
	player.set_direction()
	player.animation_player.play("idle")
	for i in range(1, 10):
		await get_tree().process_frame

func get_facing_direction() -> Vector2:
	match finished_direction:
		"left":
			return Vector2.LEFT
		"right":
			return Vector2.RIGHT
		_:
			return Vector2.LEFT

func _on_tree_exiting() -> void:
	if tween:
		tween.kill()
	
	reset_player()
	#var player : Player = GameData.player
