class_name ESChase
extends EnemyState

@export var chase_speed : float = 100

@export var attack_state : ESAttack 

func enter() -> void:
	enemy.play_animation(anim_name if anim_name else "chase")

func re_enter() -> void:
	pass

func exit() -> void:
	pass

func physics_update( _delta : float ) -> void:
	var dir : float = sign( blackboard.target.global_position.x - enemy.global_position.x )
	if enemy.is_on_floor():
		enemy.change_direction(dir)
	enemy.velocity.x = chase_speed * blackboard.dir

func can_enter() -> bool:
	var range : float = attack_state.attack_range
	
	if attack_state.attack_area:
		range += attack_state.attack_area.size.x
	
	if attack_state:
		return blackboard.distance_to_x(enemy.global_position) > range
	else:
		return super()
