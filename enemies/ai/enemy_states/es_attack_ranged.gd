class_name ESAttackRanged
extends ESAttack

@export var projectile_spawner : Node2D
@export var projectile_to_spawn : PackedScene
@export var attack_range_circle : CollisionShape2D

func exit() -> void:
	blackboard.set_can_decide(true)
	run_cooldown()
	
	if attack_sprite:
		attack_sprite.hide()

func start() -> void:
	super()
	on_cooldown = true
	if attack_range_circle:
		var shape : CircleShape2D = attack_range_circle.shape as CircleShape2D
		attack_range = shape.radius
	#create_projectile()
	

func create_projectile() -> void:
	var projectile : Projectile = projectile_to_spawn.instantiate()
	projectile.global_position = projectile_spawner.global_position
	
	var target : Vector2
	
	if enemy.global_position.distance_to(GameData.player.global_position) > attack_range:
		target = projectile_spawner.global_position + attack_range * enemy.global_position.direction_to(GameData.player.global_position)
	else:
		target = GameData.player.global_position
	
	projectile.target = target
	enemy.add_sibling(projectile)

func can_enter() -> bool:
	if on_cooldown:
		return false
	
	if blackboard.distance_to_y(enemy.global_position) >= attack_range :
		return false
	
	return true
