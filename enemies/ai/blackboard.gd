class_name Blackboard
extends Resource

var health : float = 2
var target : Player = null
var distance_to_target : float = 1

var can_decide : bool = true
var edge_detected : bool = false
var damage_source : AttackArea = null
var dir : float = 1.0

func set_can_decide(value : bool) -> void:
	can_decide = value
	print(value)

func update_distance_to_target ( pos : Vector2 ) -> void:
	if target:
		distance_to_target = pos.distance_to( target.global_position )
	else:
		distance_to_target = -1

func distance_to_x( pos : Vector2 ) -> float:
	return abs(target.global_position.x - pos.x)
	
func distance_to_y( pos : Vector2 ) -> float:
	return abs(target.global_position.y - pos.y)
