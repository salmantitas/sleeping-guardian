class_name ESStun
extends EnemyState


# EnemyState class will inherit the following variables:
# @export var animation_name : String = "idle"
# var state_machine : EnemyStateMachine
# var enemy : Enemy
# var blackboard : Blackboard

@export var knockback_strength : float = 400
@export var knockback_duration : float = 0.1

var stun_duration : float = 0
var vel_x : float = 0

func enter() -> void:
	start()

func re_enter() -> void:
	start()

func exit() -> void:
	blackboard.can_decide = true
	
	if blackboard.target == null:
		blackboard.target = get_tree().get_first_node_in_group("Player")

func physics_update( delta : float ) -> void:
	timer += delta
	if timer <= knockback_duration:
		enemy.velocity.x = vel_x
	else:
		enemy.velocity.x = 0
	if timer >= stun_duration:
		blackboard.can_decide = true
		enemy.velocity.x = 0

func start() -> void:
	var anim : String = anim_name if anim_name else "stun"
	if enemy.animation.current_animation == anim:
		enemy.animation.seek(0)
	else:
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
