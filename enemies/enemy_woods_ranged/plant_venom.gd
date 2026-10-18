class_name PlantVenom
extends Projectile

@export var up_velocity : float = 50
@export var duration : float = 1

var gravity : float = 980
var gravity_multiplier : float = 1

var velocity : Vector2 = Vector2.ZERO

func _ready() -> void:
	if not target:
		set_physics_process(false)
		return
	
	print(global_position)
	var distance : float = Utility.distance_to_target_x(global_position, target)
	var direction : float = global_position.direction_to(target).x
	velocity.x = distance / duration * direction
	velocity.y = -up_velocity
	
	await get_tree().create_timer(duration * 2).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta * gravity_multiplier
	
	if velocity.y >= 0:
		gravity_multiplier = 1.2
	
	position += velocity * delta

func _draw() -> void:
	draw_line(global_position, target, Color.RED, 3)
