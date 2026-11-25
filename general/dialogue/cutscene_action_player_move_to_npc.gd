@tool
class_name CutsceneActionPlayerMoveToNPC extends CutsceneAction

enum Method {DURATION, SPEED}

@export var npc : NPC
@export var distance : Vector2
@export var finish_facing : bool = true
@export var stand_in_front : bool = true

@export var anim_name : String = "walk"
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
	if not npc:
		process_mode = Node.PROCESS_MODE_DISABLED
	
	tree_exiting.connect(_on_tree_exiting)

func play() -> void:
	var multiplier : float = npc.direction.x
	
	if stand_in_front:
		multiplier *= -1 
	
	var player : Player = GameData.player
	
	start_location = player.global_position
	target_location = npc.global_position - multiplier * distance
	
	distance_to_target = Utility.distance_to_target_x(start_location, target_location)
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

func _on_tween_finished() -> void:
	reset_player()
	finished.emit()

func reset_player() -> void:
	var player : Player = GameData.player
	while not player:
		await get_tree().process_frame
		player = GameData.player
	player.animation_player.speed_scale = 1
	if finish_facing:
		player.direction.x = -npc.direction.x
	else:
		player.direction.x = npc.direction.x
	player.set_direction()
	player.animation_player.play("idle")
	for i in range(1, 10):
		await get_tree().process_frame

func _on_tree_exiting() -> void:
	if tween:
		tween.kill()
	
	reset_player()
