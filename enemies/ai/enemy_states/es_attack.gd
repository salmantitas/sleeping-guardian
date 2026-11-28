class_name ESAttack
extends EnemyState

@export var attack_range : float = 100
@export var move_speed : float = 200
@export var attack_area : AttackArea
@export var move_speed_curve : Curve

@export var attack_sprite : Sprite2D

func _ready() -> void:
	
	if attack_sprite:
		attack_sprite.hide()

func enter() -> void:
	start()
	_flip_attack_sprite()
	
func re_enter() -> void:
	pass

func exit() -> void:
	if timer >= duration:
		on_cooldown = true
	blackboard.set_can_decide(true)
	run_cooldown()
	
	if attack_sprite:
		attack_sprite.hide()
	
func physics_update( delta : float ) -> void:
	timer += delta
	if timer >= duration:
		blackboard.set_can_decide(true)
	if move_speed_curve:
		var sample : float = move_speed_curve.sample(timer)
		enemy.velocity.x = move_speed * sample * blackboard.dir
	else:
		enemy.velocity.x = move_speed * blackboard.dir

func start() -> void:
	var dir : float = sign( blackboard.target.global_position.x - enemy.global_position.x )
	enemy.change_direction(dir)
	enemy.play_animation(anim_name if anim_name else "attack")
	if attack_sprite:
		attack_sprite.show()
	duration = enemy.animation.current_animation_length
	timer = 0
	blackboard.set_can_decide(false)
	#on_cooldown = true
	enemy.velocity.x = move_speed * blackboard.dir
	if attack_area:
		attack_area.flip(blackboard.dir)

func can_enter() -> bool:
	if on_cooldown:
		return false
	
	if blackboard.distance_to_y(enemy.global_position) >= (attack_area.size.y + attack_range) :
		return false
	if blackboard.distance_to_x(enemy.global_position) >= (attack_area.size.x + attack_range):
		return false
	return true
	
func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false

func _flip_attack_sprite() -> void:
	if not attack_sprite:
		return
	
	var flip : bool = blackboard.dir < 0
	attack_sprite.flip_h = flip
