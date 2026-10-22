class_name ESRelocate
extends EnemyState

var locations : Array[Vector2]
@export var cooldown : float = 5
@export var jump_velocity : float = 500

func _ready() -> void:
	while not enemy:
		await get_tree().process_frame
	
	for c in enemy.get_children():
		if c is RelocationMarker:
			locations.append(c.global_position)
			c.queue_free()

func enter() -> void:
	VisualEffects.camera_shake(5)
	blackboard.can_decide = false
	# choose location
	var target_location : Vector2 = locations.pick_random()
	while enemy.global_position == target_location:
		target_location = locations.pick_random()
	
	relocate(target_location)

func exit() -> void:
	blackboard.can_decide = true
	run_cooldown()

#func physics_update( _delta : float ) -> void:
	#if enemy.is_on_floor():
		#CameraController._apply_shake(15)

func relocate(target_location : Vector2) -> void:
	#VisualEffects.camera_shake(15)
	on_cooldown = true
	
	enemy.velocity.y = -jump_velocity
	var tween : Tween = create_tween()
	var relocate_time : float = 1
	tween.tween_property(enemy, "global_position:x", target_location.x, relocate_time)
	#tween.tween_callback(landing_effect)
	await tween.finished
	VisualEffects.camera_shake(10)
	blackboard.can_decide = true
	

func landing_effect() -> void:
	blackboard.can_decide = true
	
func can_enter() -> bool:
	if locations.size() <= 0:
		return false
	
	return not on_cooldown

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false
