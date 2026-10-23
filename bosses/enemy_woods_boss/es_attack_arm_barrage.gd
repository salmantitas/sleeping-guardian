class_name ESAttackArmBarrage
extends EnemyState

@export var cooldown : float = 3
var max_combo : int = 4
var combo_counter : int = 0

@onready var arm_front_pivot: Node2D = $"../../ArmPivot/ArmFrontPivot"
@onready var arm_back_pivot: Node2D = $"../../ArmPivot/ArmBackPivot"

func enter() -> void:
	blackboard.can_decide = false
	enemy.animation.animation_finished.connect(_on_anim_finished)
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
	
	var target_position : Vector2 = GameData.player.global_position
	
	var tween : Tween = create_tween()
	var dur : float = 1
	if anim_num == 1:
		tween.tween_property(arm_front_pivot, "global_position:x", target_position.x, dur)
	elif anim_num == 2:
		tween.tween_property(arm_back_pivot, "global_position:x", target_position.x, dur)
	#duration = enemy.animation.current_animation_length
	#timer = 0
	blackboard.can_decide = false
	#on_cooldown = true

func _on_anim_finished(_name : String) -> void:
	combo_counter += 1
	
	if combo_counter >= max_combo:
		blackboard.can_decide = true
		on_cooldown = true
	else:
		start()

func can_enter() -> bool:
	return not on_cooldown

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false
