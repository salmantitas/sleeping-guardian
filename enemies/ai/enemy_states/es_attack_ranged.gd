class_name ESAttackRanged
extends ESAttack

@export var projectile_spawner : Node2D
@export var projectile_to_spawn : PackedScene

func start() -> void:
	super()
	var projectile : Projectile = projectile_to_spawn.instantiate()
	print(projectile_spawner.global_position)
	print(projectile.global_position)
	projectile.global_position = projectile_spawner.global_position
	projectile.target = GameData.player.global_position
	enemy.add_sibling(projectile)
