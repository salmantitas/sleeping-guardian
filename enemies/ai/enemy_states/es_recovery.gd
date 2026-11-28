class_name ESRecovery
extends ESStun


# EnemyState class will inherit the following variables:
# @export var animation_name : String = "idle"
# var state_machine : EnemyStateMachine
# var enemy : Enemy
# var blackboard : Blackboard

func start() -> void:
	timer = 0
	var anim : String = anim_name if anim_name else "recovery"
	enemy.play_animation( anim )
	stun_duration = enemy.animation.current_animation_length
	blackboard.set_can_decide(false)
	
	
	_calculate_velocity(blackboard.damage_source)
	blackboard.damage_source = null
	
func _calculate_velocity(a : AttackArea) -> void:
	vel_x = 1
	if not a:
		vel_x = 0
		return
	if a.global_position.x > enemy.global_position.x:
		vel_x = -1
	vel_x *= knockback_strength
