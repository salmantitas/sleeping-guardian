class_name ESWoodsBossRecovery
extends ESRecovery

@onready var arm_pivot: Node2D = $"../../ArmPivot"
@onready var arm_front_pivot: Node2D = $"../../ArmPivot/ArmFrontPivot"
@onready var arm_front_top: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontTop"
@onready var arm_front_bottom: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontBottom"
@onready var arm_back_pivot: Node2D = $"../../ArmPivot/ArmBackPivot"
@onready var arm_back_top: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackTop"
@onready var arm_back_bottom: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackBottom"

func enter() -> void:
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
