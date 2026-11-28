class_name ESRelocate
extends EnemyState

@export var jump_mult : float = 5
@export var move_speed : float = 300

@onready var arm_pivot: Node2D = $"../../ArmPivot"
@onready var arm_front_pivot: Node2D = $"../../ArmPivot/ArmFrontPivot"
@onready var arm_front_top: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontTop"
@onready var arm_front_bottom: Sprite2D = $"../../ArmPivot/ArmFrontPivot/ArmFrontBottom"
@onready var arm_back_pivot: Node2D = $"../../ArmPivot/ArmBackPivot"
@onready var arm_back_top: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackTop"
@onready var arm_back_bottom: Sprite2D = $"../../ArmPivot/ArmBackPivot/ArmBackBottom"

@onready var cooldown_timer: Timer = $Timer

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
	
	#cooldown_timer.wait_time = cooldown
	
func enter() -> void:
	#print("Entering")
	blackboard.set_can_decide(false)
	blackboard.damage_source = null
	
	#var arm_tween : Tween = create_tween()
	#var tween_duration : float = 0.1
	#arm_tween.set_parallel()
	#arm_tween.tween_property(arm_pivot, "position", Vector2(0,-74), tween_duration)
	#arm_tween.tween_property(arm_front_pivot, "position", Vector2(-43,-32), tween_duration)
	#arm_tween.tween_property(arm_back_pivot, "position", Vector2(47,-38), tween_duration)
	#arm_tween.tween_property(arm_front_top, "position", Vector2(-6,9), tween_duration)
	#arm_tween.tween_property(arm_front_bottom, "position", Vector2(-16,56), tween_duration)
	#arm_tween.tween_property(arm_back_top, "position", Vector2(9,15), tween_duration)
	#arm_tween.tween_property(arm_back_bottom, "position", Vector2(18,62), tween_duration)
	#
	#arm_tween.tween_callback(arms_in_position)
	arms_in_position()

func re_enter() -> void:
	print("Re-Entering")
	blackboard.damage_source = null
	on_cooldown = true
	run_cooldown()
	#enter()

func arms_in_position() -> void:
	
	enemy.animation.play("relocate")
	enemy.animation.pause()
	
	var target_location : Vector2 = locations.pick_random()
	while enemy.global_position.x == target_location.x:
		target_location = locations.pick_random()
	
	VisualEffects.camera_shake(5)
	
	relocate(target_location)

func exit() -> void:
	#enemy.animation.seek(1.6, true)
	#arm_pivot.position = Vector2(0, -74)
	#arm_front_pivot.position =  Vector2(10, 9)
	#arm_back_pivot.position = Vector2(-7, 15)
	#print(str("Exit pos",$"../../ArmPivot".position))
	#print("Exiting Relocate")
	blackboard.set_can_decide(true)
	run_cooldown()

func physics_update( delta : float ) -> void:
	#timer += delta
	#
	#if timer >= relocate_duration + 1:
		##enemy.velocity.y = jump_speed
		#exit()
		#timer = 0
		#enemy.animation.seek(1.6, true)
		#print(blackboard.can_decide)
	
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
	
	$"../../ArmPivot/ArmFrontPivot/ArmFrontTop/HazardArea".deactivate(relocate_duration)
	$"../../ArmPivot/ArmFrontPivot/ArmFrontBottom/HazardArea".deactivate(relocate_duration)
	$"../../ArmPivot/ArmBackPivot/ArmBackTop/HazardArea".deactivate(relocate_duration)
	$"../../ArmPivot/ArmBackPivot/ArmBackBottom/HazardArea".deactivate(relocate_duration)
	$"../../HazardArea".deactivate(relocate_duration/2)
	
	jump_speed = relocate_duration * jump_mult
	
	enemy.velocity.y = -jump_speed
	
	tween.tween_property(enemy, "global_position:x", target_location.x, relocate_duration)
	#tween.tween_interval()
	tween.tween_callback(landing_effect)

func landing_effect() -> void:
	VisualEffects.camera_shake(10)
	#enemy.animation.seek(1.6, true)
	blackboard.set_can_decide(true)
	#print(blackboard.can_decide)
	
func can_enter() -> bool:
	if locations.size() <= 0:
		return false	
	#print(on_cooldown)
	return not on_cooldown

func run_cooldown() -> void:
	if not cooldown_timer.is_stopped():
		cooldown_timer.stop()
		print("Relocate cooldown restarted")
	
	cooldown_timer.start(cooldown)
	#
	await cooldown_timer.timeout
	#await get_tree().create_timer(cooldown).timeout
	on_cooldown = false

func set_anim_frame() -> void:
	var frame : float = remap(enemy.velocity.y, -jump_speed, jump_speed, 0.0, 1.6)
	#print(str(enemy.animation.current_animation, ": ", frame))
	enemy.animation.seek(frame, true)
