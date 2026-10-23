class_name ESRelocate
extends EnemyState

@export var cooldown : float = 5
@export var jump_mult : float = 5
@export var move_speed : float = 300

var locations : Array[Vector2]
var relocate_duration : float

var jump_speed : float

func _ready() -> void:
	while not enemy:
		await get_tree().process_frame
	
	for c in enemy.get_children():
		if c is RelocationMarker:
			locations.append(c.global_position)
			c.queue_free()

func enter() -> void:
	#print(str("Entry pos",$"../../ArmPivot".position))
	enemy.animation.play("relocate")
	enemy.animation.pause()
	blackboard.can_decide = false
	
	var target_location : Vector2 = locations.pick_random()
	while enemy.global_position.x == target_location.x:
		target_location = locations.pick_random()
	
	VisualEffects.camera_shake(5)
	timer = 0
	relocate(target_location)

func exit() -> void:
	timer = 0
	enemy.animation.seek(1.6, true)
	#print(str("Exit pos",$"../../ArmPivot".position))
	blackboard.can_decide = true
	run_cooldown()

func physics_update( delta : float ) -> void:
	timer += delta
	
	#if timer >= relocate_duration / 2 and enemy.velocity.y < 0:
		#enemy.velocity.y = 0
	
	set_anim_frame()
	
	if blackboard.target == null:
		return 
	var dir : float = sign( blackboard.target.global_position.x - enemy.global_position.x )
	
	enemy.change_direction(dir)

func relocate(target_location : Vector2) -> void:
	on_cooldown = true
	
	var tween : Tween = create_tween()
	
	var distance : float = Utility.distance_to_target_x(enemy.global_position, target_location)
	
	relocate_duration = distance / move_speed
	
	jump_speed = relocate_duration * jump_mult
	
	enemy.velocity.y = -jump_speed
	
	tween.tween_property(enemy, "global_position:x", target_location.x, relocate_duration)
	#tween.tween_interval()
	tween.tween_callback(landing_effect)
	

func landing_effect() -> void:	
	VisualEffects.camera_shake(10)
	blackboard.can_decide = true
	
func can_enter() -> bool:
	if locations.size() <= 0:
		return false
	
	return not on_cooldown

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false

func set_anim_frame() -> void:
	var frame : float = remap(enemy.velocity.y, -jump_speed, jump_speed, 0.0, 1.6)
	enemy.animation.seek(frame, true)
