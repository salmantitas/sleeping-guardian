class_name ESWander
extends EnemyState

const DIRECTIONS = [Vector2.LEFT, Vector2.RIGHT]

@export var wander_range : int = 64 : set = _set_wander_range
@export var wander_speed : float = 50.0
@export var wander_duration : float = 1

var _direction : Vector2
var original_position : Vector2
var wander_timer : float = 0
#@export var cooldown : float = 1

func _ready() -> void:
	await get_tree().process_frame
	original_position = enemy.global_position
		
func enter() -> void:
	var anim : String = anim_name if anim_name else "walk"
	enemy.play_animation( anim )

func re_enter() -> void:
	pass

func exit() -> void:
	pass

func physics_update( _delta : float ) -> void:
	if wander_timer == 0:
		_direction = DIRECTIONS[ randi_range(0,1) ]
	
	wander_timer += _delta
	
	if wander_timer >= wander_duration:
		on_cooldown = true
		run_cooldown()
		wander_timer = 0
	
	if Utility.distance_to_target_x(original_position, enemy.global_position) > wander_range:
		_direction = direction_to(original_position)
		
	enemy.blackboard.dir = _direction.x
	enemy.change_direction(_direction.x)
	enemy.velocity.x = wander_speed * _direction.x	
	
func _set_wander_range(value : int) -> void:
	wander_range = value

func direction_to(target_position : Vector2) -> Vector2:
	var _direction : Vector2 = enemy.global_position.direction_to(target_position)
	if _direction.x > 0:
		return Vector2.RIGHT
	elif _direction.x < 0:
		return Vector2.LEFT
	
	return Vector2.ZERO

func can_enter() -> bool:
	return not on_cooldown # wander_timer < wander_duration

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false
