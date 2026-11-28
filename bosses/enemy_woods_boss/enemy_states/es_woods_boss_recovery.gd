class_name ESWoodsBossRecovery
extends ESRecovery

@onready var arm_pivot: Node2D = $"../../ArmPivot"
@onready var arm_front_pivot: Node2D = $"../../ArmPivot/ArmFrontPivot"
@onready var arm_front_top: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontTop"
@onready var arm_front_bottom: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontBottom"
@onready var arm_back_pivot: Node2D = $"../../ArmPivot/ArmBackPivot"
@onready var arm_back_top: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackTop"
@onready var arm_back_bottom: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackBottom"

func _ready() -> void:
	timer = -1

func enter() -> void:
	blackboard.set_can_decide(false)
	#print("Starting recovery")
	knockback_strength = 0
	var arm_tween : Tween = create_tween()
	var tween_duration : float = 0.5
	arm_tween.set_parallel()
	arm_tween.tween_property(arm_pivot, "position", Vector2(0,-130), tween_duration)
	arm_tween.tween_property(arm_front_pivot, "position", Vector2(-43,-40), tween_duration)
	arm_tween.tween_property(arm_back_pivot, "position", Vector2(47,-36), tween_duration)
	arm_tween.tween_property(arm_front_top, "position", Vector2(4,13), tween_duration)
	arm_tween.tween_property(arm_front_bottom, "position", Vector2(-8,52), tween_duration)
	arm_tween.tween_property(arm_back_top, "position", Vector2(-2,22), tween_duration)
	arm_tween.tween_property(arm_back_bottom, "position", Vector2(5,56), tween_duration)
	
	arm_tween.tween_callback(start)

func re_enter() -> void:
	blackboard.set_can_decide(false)
	#print("Starting recovery")
	knockback_strength = 0
	var arm_tween : Tween = create_tween()
	var tween_duration : float = 0.5
	arm_tween.set_parallel()
	arm_tween.tween_property(arm_pivot, "position", Vector2(0,-130), tween_duration)
	arm_tween.tween_property(arm_front_pivot, "position", Vector2(-43,-40), tween_duration)
	arm_tween.tween_property(arm_back_pivot, "position", Vector2(47,-36), tween_duration)
	arm_tween.tween_property(arm_front_top, "position", Vector2(4,13), tween_duration)
	arm_tween.tween_property(arm_front_bottom, "position", Vector2(-8,52), tween_duration)
	arm_tween.tween_property(arm_back_top, "position", Vector2(-2,22), tween_duration)
	arm_tween.tween_property(arm_back_bottom, "position", Vector2(5,56), tween_duration)
	
	arm_tween.tween_callback(start)

func exit() -> void:
	#blackboard.set_can_decide(true)
	timer = -1
	if blackboard.target == null:
		blackboard.target = GameData.player

func physics_update( delta : float ) -> void:
	if timer < 0:
		return
	
	timer += delta
	if timer <= knockback_duration:
		enemy.velocity.x = vel_x
	else:
		enemy.velocity.x = 0
	if timer >= stun_duration:
		blackboard.set_can_decide(true)
		enemy.velocity.x = 0
