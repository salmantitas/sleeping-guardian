class_name ESWoodsBossIdle
extends ESIdle

@onready var arm_pivot: Node2D = $"../../ArmPivot"

func enter() -> void:
	super()
	blackboard.set_can_decide(false)
	timer = 0

func physics_update( delta : float ) -> void:
	timer += delta
	if timer >= duration:
		blackboard.set_can_decide(true)

func exit() -> void:
	blackboard.set_can_decide(true)
	arm_pivot.position = Vector2(0, -74)
