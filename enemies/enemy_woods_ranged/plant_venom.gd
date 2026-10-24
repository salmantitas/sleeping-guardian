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
	
	# h = (y + x)^2 / 2x
	
	# y = -(x - h)^2 
	
	var relative_pos : Vector2 = target - global_position
	
	#print(relative_pos)
	
	if relative_pos.y >= 0:
		if relative_pos.y >= 40:
			up_velocity -= 10
		if relative_pos.y >= 80:
			up_velocity -= 10
		if relative_pos.y >= 120:
			up_velocity -= 10
	else:
		if relative_pos.y <= 40:
			up_velocity += 10
		if relative_pos.y <= 80:
			up_velocity += 10
	
	var horizontal_displacement : float = (relative_pos.y + pow(relative_pos.x, 2)) / (2 * relative_pos.x)
	
	var distance : float = 2 * horizontal_displacement
	
	if abs(relative_pos.x) <= 20:
		velocity.x = 10
	if abs(relative_pos.x) <= 10:
		velocity.x = 5
	if abs(relative_pos.x) <= 5:
		velocity.x = 0.5
	if abs(relative_pos.x) <= 1:
		velocity.x = 0
	
	if abs(relative_pos.x) > 20:
		velocity.x = distance / duration # * direction
	velocity.y = -up_velocity
	
	await get_tree().create_timer(duration * 2).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta * gravity_multiplier
	
	if velocity.y >= 0:
		gravity_multiplier = 1.2
	
	position += velocity * delta
