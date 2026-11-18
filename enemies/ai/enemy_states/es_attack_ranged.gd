class_name ESAttackRanged
extends ESAttack

@export var projectile_spawner : Node2D
@export var projectile_to_spawn : PackedScene

func start() -> void:
	super()
	#create_projectile()
	

func create_projectile() -> void:
	var projectile : Projectile = projectile_to_spawn.instantiate()
	projectile.global_position = projectile_spawner.global_position
	projectile.target = GameData.player.global_position
	enemy.add_sibling(projectile)

func can_enter() -> bool:
	if on_cooldown:
		return false
	
	if blackboard.distance_to_y(enemy.global_position) >= attack_range :
		return false
	
	return true
