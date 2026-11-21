class_name Player
extends CharacterBody2D

signal direction_changed(direction : Vector2)
signal walk_toggled_signal()
signal damage_taken
signal death

@onready var collision_stand: CollisionShape2D = $CollisionStand
@onready var collision_crouch: CollisionShape2D = $CollisionCrouch

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var input_label: Label = $InputLabel

@onready var one_way_platform_shape_cast: ShapeCast2D = $OneWayPlatformShapeCast

@onready var raycast_bottom_left: RayCast2D = $WallJump/BottomLeft
@onready var raycast_bottom_right: RayCast2D = $WallJump/BottomRight

@onready var raycast_ledge_right_up: RayCast2D = $LedgeGrab/LedgeRightUp
@onready var raycast_ledge_left_up: RayCast2D = $LedgeGrab/LedgeLeftUp
@onready var raycast_ledge_right_down: RayCast2D = $LedgeGrab/LedgeRightDown
@onready var raycast_ledge_left_down: RayCast2D = $LedgeGrab/LedgeLeftDown

@onready var platform_climb_shape_cast: ShapeCast2D = $PlatformClimbShapeCast

@onready var damage_area: DamageArea = %DamageArea

#region /// Export Variables
@export var walk_speed : float = 60
@export var run_speed : float = 90
#@export var walk_acceleration : float = 4
#@export var run_acceleration : float = 60
#@export var walk_deceleration : float = 60
#@export var run_deceleration : float = 40
@export var walk_toggled : bool = false

@export var max_fall_velocity : float = 600

@export var air_acceleration : float = 15
@export var air_deceleration : float = 20
@export var wall_kick_acceleration : float = 4
@export var wall_kick_deceleration : float = 50
@export var wall_speed_y_peak : float = 0
@export var wall_jump_velocity : float = 200
@export var wall_h_speed_velocity : float = 150
#endregion

var controls_frozen : bool = true

var previous_direction : Vector2

#region /// Player Stack
var lives : int = 3 : 
	set(value):
		lives = clamp(value, 0, max_lives)
		SignalBus.player_life_changed.emit(lives, max_lives)
var max_lives : int = 3 :
	set(value):
		max_lives = value
		lives = value
		SignalBus.player_life_changed.emit(lives, max_lives)
#endregion


#region /// Standard Variables
var direction : Vector2 = Vector2.ZERO
var gravity : float = 980
var gravity_multiplier : float = 1
#endregion

var wall_direction : Vector2 = Vector2.ZERO
var ledge_direction : Vector2 = Vector2.ZERO

var collision_map : TileMapLayer

#region /// State Machine Variables
var states : Array[PlayerState]
var current_state : PlayerState :
	get : return states.front()
var previous_state : PlayerState :
	get : return states[1]
#endregion

@onready var attack_sprite: Sprite2D = $AttackSprite
@onready var attack_area: AttackArea = $AttackArea
@onready var sword_pivot: Node2D = $SwordPivot


#debug
var god_mode : bool = false

func _ready() -> void:
	initialize_states()
	input_label.hide()
	
	#DialogueSystem.started.connect(_on_dialogue_started)
	#DialogueSystem.finished.connect(_on_dialogue_finished)
	SignalBus.player_spawned.connect(_on_player_spawned)
	
	#SignalBus.input_hint_changed.connect(_input_hint_changed)
	damage_area.damage_taken.connect( _on_damage_taken )
	lives = max_lives

func _unhandled_input(event: InputEvent) -> void:
	
	if controls_frozen:
		return
	
	#if event.is_action_released("toggle_walk"):
		#walk_toggled = !walk_toggled
		#walk_toggled_signal.emit()
	
	## Variable Height Jump
	#if event.is_action_released("jump") and velocity.y < 0:
		#velocity.y *= 0.5
		
	if Input.is_action_pressed("up"):
		SignalBus.player_interacted.emit("")
	elif event.is_action_pressed( "pause"):
		get_tree().paused = true
		var pause_menu : PauseMenu = load("uid://cf7mha8mguh3o").instantiate()
		add_child(pause_menu)
		return
	
	change_state( current_state.handle_input(event))
	
	# DEBUG
	if OS.is_debug_build():
		if event is InputEventKey and event.is_pressed():
			if event.keycode == KEY_MINUS:
				lives -= 1
			elif event.keycode == KEY_EQUAL:
				lives += 1
			elif event.keycode == KEY_BACKSPACE:
				max_lives += 1
			elif event.keycode == KEY_G:
				god_mode = !god_mode
	# END DEBUG

func _process(delta: float) -> void:
	if controls_frozen:
		velocity.x = 0
		return
	
	update_direction()
	change_state( current_state.process(delta) )

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta * gravity_multiplier
	velocity.y = clampf(velocity.y, -1000, max_fall_velocity)
		
	move_and_slide()
	
	if controls_frozen:
		velocity.x = 0
		return
	change_state( current_state.physics_process(delta) )

func initialize_states() -> void:
	states = []
	
	#gather all states
	for c in $States.get_children():
		if c is PlayerState:
			states.append(c)
			c.player = self

	if states.size() == 0:
		return
	
	#initialize all states
	for state in states:
		state.init()
		
	#set our first state
	change_state(current_state)
	current_state.enter()
	#$StateLabel.text = current_state.name

func change_state( new_state : PlayerState) -> void:
	#check if the new state is valid
	if new_state == null:
		return
	elif new_state == current_state:
		return
	
	# Exit current state if valid
	if current_state:
		current_state.exit()
	
	# Make new state current and start
	states.push_front(new_state)
	current_state.enter()
	
	# Keep the array short (current, previous and the one before)
	states.resize(3)
	
	#print(current_state.name)
	#$StateLabel.text = current_state.name

func update_direction() -> void:
	#if current_state.name == "Attack":
		#return
	
	previous_direction = direction
	
	var x_axis : float = Input.get_axis("left", "right")
	var y_axis : float = Input.get_axis("up", "down")
	direction = Vector2(x_axis, y_axis)
	
	direction_changed.emit(direction)
	
	set_direction()
		
		
	#moving.emit(direction.x)

func set_direction() -> void:
	if previous_direction.x != direction.x:
		attack_area.flip( direction.x )
	if direction.x < 0:
		#LEFT
		sprite.flip_h = true
		sword_pivot.scale.x = -1
		attack_sprite.flip_h = true
		#attack_sprite.position.x = -7
	elif direction.x > 0:
		#RIGHT
		sprite.flip_h = false
		sword_pivot.scale.x = 1
		attack_sprite.flip_h = false
		#attack_sprite.position.x = 7

func override_direction(_direction : Vector2) -> void:
	previous_direction = direction
	direction = _direction
	direction_changed.emit(direction)
	set_direction()

func wall_jump() -> void:
	get_wall_direction()

func get_wall_direction() -> void:
	if raycast_bottom_left.is_colliding():
		wall_direction = Vector2.LEFT
	elif raycast_bottom_right.is_colliding():
		wall_direction = Vector2.RIGHT
	else:
		wall_direction = Vector2.ZERO

func handle_ledge_grab() -> void:
	if raycast_ledge_left_down.is_colliding() and not raycast_ledge_left_up.is_colliding():
		if direction.x < 0: # Can add another if for grab key
			print("Ledge Grab")
			#velocity = Vector2.ZERO
			# change state : Ledge Grab
	if raycast_ledge_right_down.is_colliding() and not raycast_ledge_right_up.is_colliding():
		if direction.x > 0: # Can add another if for grab key
			print("Ledge Grab")
			#velocity = Vector2.ZERO
			# change state : Ledge Grab
			
func set_collision_map(tile : TileMapLayer) -> void:
	collision_map = tile

func _on_damage_taken( _a : AttackArea ) -> void:
	if god_mode:
		return
		
	lives -= 1 #a.damage
	damage_taken.emit()
	
	if lives <= 0:
		death.emit()

func _input_hint_changed(hint : String) -> void:
	input_label.show()
	input_label.text = hint

#func freeze_controls(freeze : bool = true) -> void:
	#controls_frozen = freeze

func _get_move_speed() -> float:
	if walk_toggled:
		return walk_speed
	else: 
		return run_speed 

#func _get_acceleration() -> float:
	#if walk_toggled:
		#return walk_acceleration
	#else: 
		#return run_acceleration 
#
#func _get_deceleration() -> float:
	#if walk_toggled:
		#return walk_deceleration
	#else: 
		#return run_deceleration 

func _on_player_spawned() -> void:
	if current_state.name.to_lower() == "cutscene":
		return
	controls_frozen = false

#func _on_dialogue_started() -> void:
	#controls_frozen = true
	#
#func _on_dialogue_finished() -> void:
	#controls_frozen = false
