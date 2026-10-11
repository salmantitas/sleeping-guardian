class_name ESDeath
extends EnemyState

# EnemyState class will inherit the following variables:
# @export var animation_name : String = "idle"
# var state_machine : EnemyStateMachine
# var enemy : Enemy
# var blackboard : Blackboard

@export var knockback_strength : float = 600
@export var knockback_duration : float = 0.1

var duration : float = 0
var vel_x : float = 0
var timer : float = 0

@export_category( "Audio" )
@export var audio : AudioStream

func enter() -> void:
	enemy.play_animation( anim_name if anim_name else "death")
	Audio.play_spatial_sound(audio, enemy.global_position)
	
	duration = enemy.animation.current_animation_length
	timer = 0
	_calculate_velocity(blackboard.damage_source)
	blackboard.damage_source = null
	blackboard.can_decide = false
	
	await enemy.animation.animation_finished
	enemy.queue_free()

func re_enter() -> void:
	pass

func exit() -> void:
	pass

func physics_update( delta : float ) -> void:
	timer += delta
	
	if timer <= knockback_duration:
		enemy.velocity.x = vel_x
	else:
		enemy.velocity.x = 0
		
	if timer >= duration:
		blackboard.can_decide = true

func _calculate_velocity(a : AttackArea) -> void:
	vel_x = 1
	if a.global_position.x > enemy.global_position.x:
		vel_x = -1
	vel_x *= knockback_strength
