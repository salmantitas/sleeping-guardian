class_name Player
extends CharacterBody2D

@export var speed = 100
@export var jump_velocity = -250

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var input_label: Label = $InputLabel

func _ready() -> void:
	input_label.hide()
	SignalBus.input_hint_changed.connect(_input_hint_changed)

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	if direction > 0:
		sprite_2d.flip_h = false
	elif direction < 0:
		sprite_2d.flip_h = true
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_pressed("action"):
		SignalBus.player_interacted.emit("")

func _input_hint_changed(hint : String) -> void:
	input_label.show()
	input_label.text = hint
