class_name ESRecovery
extends ESStun


# EnemyState class will inherit the following variables:
# @export var animation_name : String = "idle"
# var state_machine : EnemyStateMachine
# var enemy : Enemy
# var blackboard : Blackboard

func start() -> void:
	var anim : String = anim_name if anim_name else "recovery"
	#if enemy.animation.current_animation == anim:
		#enemy.animation.seek(0)
	#else:
	enemy.play_animation( anim )
	stun_duration = enemy.animation.current_animation_length
	timer = 0
	_calculate_velocity(blackboard.damage_source)
	blackboard.damage_source = null
	blackboard.can_decide = false
	
func _calculate_velocity(a : AttackArea) -> void:
	vel_x = 1
	if not a:
		vel_x = 0
		return
	if a.global_position.x > enemy.global_position.x:
		vel_x = -1
	vel_x *= knockback_strength
