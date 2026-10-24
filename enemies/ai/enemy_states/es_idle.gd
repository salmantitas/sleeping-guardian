class_name ESIdle
extends EnemyState

#@onready var arm_pivot: Node2D = $"../../ArmPivot"

func enter() -> void:
	enemy.animation.play(anim_name if anim_name else "idle")
	enemy.velocity = Vector2.ZERO

func re_enter() -> void:
	pass

#func exit() -> void:
	#arm_pivot.position = Vector2(0, -74)

func physics_update( _delta : float ) -> void:
	if blackboard.target == null:
		return 
	var dir : float = sign( blackboard.target.global_position.x - enemy.global_position.x )
	enemy.change_direction(dir)
