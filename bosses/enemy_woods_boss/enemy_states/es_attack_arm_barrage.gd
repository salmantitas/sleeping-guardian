class_name ESAttackArmBarrage
extends EnemyState

@export var audio : AudioStream

var max_combo : int = 4
var combo_counter : int = 0

@onready var arm_pivot: Node2D = $"../../ArmPivot"
@onready var arm_front_pivot: Node2D = $"../../ArmPivot/ArmFrontPivot"
@onready var arm_front_top: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontTop"
@onready var arm_front_bottom: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontBottom"
@onready var arm_back_pivot: Node2D = $"../../ArmPivot/ArmBackPivot"
@onready var arm_back_top: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackTop"
@onready var arm_back_bottom: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackBottom"

var arm_front_original_position : Vector2
var arm_back_original_position : Vector2

func enter() -> void:
	combo_counter = 0
	
	blackboard.set_can_decide(false)
	enemy.animation.animation_finished.connect(_on_anim_finished)
	
	#var arm_tween : Tween = create_tween()
	#var tween_duration : float = 0.1
	#arm_tween.set_parallel()
	##arm_tween.tween_property(arm_pivot, "position", Vector2(0,-130), tween_duration)
	##arm_tween.tween_property(arm_front_pivot, "position:y", 20, tween_duration)
	##arm_tween.tween_property(arm_back_pivot, "position:y", -38, tween_duration)
	#
	#arm_tween.tween_callback(_on_arm_tween_finished)
	
	_on_arm_tween_finished()

func _on_arm_tween_finished() -> void:

	arm_pivot.position = Vector2(0, -74)
	arm_front_pivot.position =  Vector2(-43, -32)
	arm_back_pivot.position = Vector2(47, -30)
	#arm_back_pivot.global_position = 
	#arm_back_pivot.position.y = -38
	
	arm_front_original_position = arm_front_pivot.global_position
	arm_back_original_position = arm_back_pivot.global_position
	
	timer = 0
	
	start()
	
func re_enter() -> void:
	pass

func exit() -> void:
	combo_counter = 0
	blackboard.set_can_decide(true)
	arm_pivot.position = Vector2(0, -74)
	arm_front_pivot.position =  Vector2(-43, -32)
	arm_back_pivot.position = Vector2(47, -30)
	
	run_cooldown()
	
func physics_update(delta : float) -> void:
		
	timer += delta

func start() -> void:
	var dir : float = sign( GameData.player.global_position.x - enemy.global_position.x )
	enemy.change_direction(dir)
	var anim_num : int = (combo_counter % 2) + 1
	enemy.play_animation(str("attack_", anim_num))
	
	_on_tween_finished()

func _on_tween_finished() -> void:
	
	if enemy.animation.current_animation_position > 0.9:
		VisualEffects.camera_shake(5)
		Audio.play_spatial_sound(audio)
		return
	
	var tween : Tween = create_tween()
	var dur : float = 0.1
	
	var anim_num : int = (combo_counter % 2) + 1
	var player_position : Vector2 = GameData.player.global_position
	var target_position : Vector2
	
	var pivot_offset : Vector2
	var total_distance : float
	var distance_per_step : float
	
	if anim_num == 1:
		pivot_offset = Vector2(0, 100)
		
		total_distance = (player_position - pivot_offset).x - arm_front_pivot.global_position.x
		distance_per_step = total_distance * timer / enemy.animation.current_animation_length
		target_position = arm_front_pivot.global_position + Vector2(distance_per_step, 0)
		
		tween.tween_property(arm_front_pivot, "global_position", target_position, dur)
	elif anim_num == 2:
		pivot_offset = Vector2(0, 200)
		
		total_distance = (player_position - pivot_offset).x - arm_back_pivot.global_position.x
		distance_per_step = total_distance * timer / enemy.animation.current_animation_length
		target_position = arm_back_pivot.global_position + Vector2(distance_per_step, 0)
		
		tween.tween_property(arm_back_pivot, "global_position", target_position , dur)
	
	tween.tween_callback(_on_tween_finished)

func _on_anim_finished(_name : String) -> void:
	combo_counter += 1
	timer = 0
	
	#var camera_shake_strenght = 3
	
	if combo_counter >= max_combo:
		var tween_up : Tween = create_tween()
		var dur_up : float = 0.2
		
		#print(str("Pivot Original: ", arm_front_original_position	))
		
		tween_up.tween_property(arm_front_pivot, "global_position", arm_front_pivot.global_position - Vector2(0, 320), dur_up)
		tween_up.parallel().tween_property(arm_back_pivot, "global_position", arm_back_pivot.global_position - Vector2(0, 320), dur_up)
		
		tween_up.tween_callback(tween_return)
		
		
	else:
		start()

func tween_return() -> void:
	var tween_return : Tween = create_tween()
	var dur_return : float = 0.4
	tween_return.tween_property(arm_front_pivot, "global_position", arm_front_original_position, dur_return)
	tween_return.parallel().tween_property(arm_back_pivot, "global_position", arm_back_original_position, dur_return)
	
	await tween_return.finished
	
	blackboard.set_can_decide(true)
	on_cooldown = true

func can_enter() -> bool:
	return not on_cooldown

func run_cooldown() -> void:
	
	on_cooldown = false
