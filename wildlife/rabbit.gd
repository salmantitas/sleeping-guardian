class_name Rabbit
extends CharacterBody2D

@export var move_speed : float = 50
@export var jump_speed : float = 100
@export var idle_timer : float = 3
@export var move_timer : float = 1
@export var move_distance : float = 50
@export var max_wander_distance : float = 200 

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $Sprite2D/AnimationPlayer

var state : String = "idle"
var state_timer : float = 0
var entering_state : bool = true
var direction : float
var target : Vector2
var origin_point: Vector2

func _ready() -> void:
	origin_point = global_position

func _physics_process(delta: float) -> void:
	state_timer += delta
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		#print(velocity.y)
	
	set_direction()
	
	if state == "idle":
		idle_state()
		if state_timer >= idle_timer:
			state_timer = 0
			state = "move"
			entering_state = true
			print("Idle End")
	elif state == "move":
		move_state(delta)
		if state_timer >= move_timer:
			state_timer = 0
			state = "idle"
			entering_state = true
			print("Move End")
	
	move_and_slide()
	
func idle_state() -> void:
	if entering_state:
		animation_player.play(state)
		entering_state = false
		velocity.x = 0
	
func move_state(delta : float) -> void:
	#print("Move " + str(state_timer))
	if entering_state:
		direction = randi_range(-1, 1)
		
		if direction == 0:
			state = "idle"
			return
		
		animation_player.play(state)
		entering_state = false
		target = Vector2.ZERO
				
		target.x = direction * move_distance
		
		velocity.y = -jump_speed
	
	velocity.x = move_speed * direction
	
	if is_on_floor():
		velocity.y = -jump_speed
	
	if Utility.distance_to_target_x(origin_point, global_position) >= max_wander_distance:
		direction -= 1
		velocity.x = move_speed * direction
	#var destination : float = global_position.x + target.x
	#
	#if abs(global_position.x - destination) >= 5 :

func update_direction(target : Vector2) -> void:
	direction = global_position.direction_to(target).x
	set_direction()

func set_direction() -> void:
	if direction == 1:
		sprite_2d.flip_h = false
	elif direction == -1:
		sprite_2d.flip_h = true

func update_animation() -> void:
	animation_player.play(state)
