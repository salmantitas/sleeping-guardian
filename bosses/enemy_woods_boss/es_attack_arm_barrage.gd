class_name ESAttackArmBarrage
extends EnemyState

@export var cooldown : float = 3
var max_combo : int = 4
var combo_counter : int = 0

@onready var arm_front_pivot: Node2D = $"../../ArmPivot/ArmFrontPivot"
@onready var arm_back_pivot: Node2D = $"../../ArmPivot/ArmBackPivot"

var arm_front_original_position : Vector2
var arm_back_original_position : Vector2

func enter() -> void:
	blackboard.can_decide = false
	enemy.animation.animation_finished.connect(_on_anim_finished)
	
	arm_front_original_position = arm_front_pivot.global_position
	arm_back_original_position = arm_back_pivot.global_position
	
	start()
	
func re_enter() -> void:
	pass

func exit() -> void:
	combo_counter = 0
	blackboard.can_decide = true
	run_cooldown()
	
#func physics_updatcan_decide = true
		
	#timer += delta
	#if timer >= duration:
		#blackboard.can_decide = true

func start() -> void:
	var dir : float = sign( blackboard.target.global_position.x - enemy.global_position.x )
	enemy.change_direction(dir)
	var anim_num : int = (combo_counter % 2) + 1
	enemy.play_animation(str("attack_", anim_num))
	
	var player_position : Vector2 = GameData.player.global_position
	var target_position : Vector2
	
	var pivot_offset : Vector2 
	pivot_offset = Vector2(0, 100)
	target_position = player_position - pivot_offset
	
	var tween : Tween = create_tween()
	var dur : float = 0.1
	if anim_num == 1:
		pivot_offset = Vector2(0, 100)
		target_position = player_position - pivot_offset
		tween.tween_property(arm_front_pivot, "global_position", target_position, dur)
	elif anim_num == 2:
		pivot_offset = Vector2(0, 110)
		target_position = player_position - pivot_offset
		tween.tween_property(arm_back_pivot, "global_position", target_position, dur)
	
	tween.tween_callback(_on_tween_finished)
	#duration = enemy.animation.current_animation_length
	#timer = 0
	#blackboard.can_decide = false
	#on_cooldown = true

func _on_tween_finished() -> void:
	
	if enemy.animation.current_animation_position > 0.9:
		return
	
	var tween : Tween = create_tween()
	var dur : float = 0.1
	
	var anim_num : int = (combo_counter % 2) + 1
	var player_position : Vector2 = GameData.player.global_position
	var target_position : Vector2
	
	var pivot_offset : Vector2 
	pivot_offset = Vector2(0, 100)
	target_position = player_position - pivot_offset
	
	if anim_num == 1:
		pivot_offset = Vector2(0, 100)
		target_position = player_position - pivot_offset
		tween.tween_property(arm_front_pivot, "global_position", target_position, dur)
	elif anim_num == 2:
		pivot_offset = Vector2(0, 110)
		target_position = player_position - pivot_offset
		tween.tween_property(arm_back_pivot, "global_position", target_position, dur)
	
	tween.tween_callback(_on_tween_finished)

func _on_anim_finished(_name : String) -> void:
	combo_counter += 1
	
	if combo_counter >= max_combo:
		var tween : Tween = create_tween()
		var dur : float = 0.5
		tween.tween_property(arm_front_pivot, "global_position", arm_front_original_position, dur)
		tween.parallel().tween_property(arm_back_pivot, "global_position", arm_back_original_position, dur)
		
		await tween.finished
		
		blackboard.can_decide = true
		on_cooldown = true
	else:
		start()

func can_enter() -> bool:
	return not on_cooldown

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false
