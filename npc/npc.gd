@tool

class_name NPC
extends CharacterBody2D

signal do_behavior_enabled

var state : String = "idle"
var direction : Vector2 = Vector2.LEFT
var direction_name : String = "left"
var do_behavior : bool = true

@export var facing_left : bool = true
@export var run_velocity : float = 100
@export var gravity_affected : bool = true

@export var npc_resource : NPCResource : set = _set_npc_resource

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D

var gravity_multiplier : float = 1
var fall_gravity_multiplier : float = 1.4

var interaction_finished_override

#var target : Vector2

func _ready() -> void:
	setup_npc()
	if Engine.is_editor_hint():
		return
	gather_interactibles()
	do_behavior_enabled.emit()
	
	if !facing_left:
		direction = Vector2.RIGHT
	update_direction(global_position + direction)
	
	interaction_finished_override = func() -> void :
		pass
	
func setup_npc() -> void:
	if npc_resource:
		if sprite_2d:
			sprite_2d.texture = npc_resource.sprite

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
		
func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	# Add the gravity.
	if not is_on_floor() and gravity_affected:
		if velocity.y >= 0:
			gravity_multiplier = fall_gravity_multiplier
		else:
			gravity_multiplier = 1
		
		velocity += get_gravity() * delta * gravity_multiplier
	
	move_and_slide()
	
	

func update_animation(anim_name : String = state) -> void:
	animation_player.play( anim_name)

func update_direction(target_position : Vector2) -> void:
	direction = global_position.direction_to(target_position)
	
	if direction.x > 0:
		sprite_2d.flip_h = false
	else:
		sprite_2d.flip_h = true

func gather_interactibles() -> void:
	for c in get_children():
		if c is DialogueInteractions:
			c.player_interacted.connect(_on_player_interacted)
			c.finished.connect(_on_interaction_finished)
			
func _on_player_interacted() -> void:
	update_direction( GameData.player.global_position)
	state = "idle"
	velocity = Vector2.ZERO
	update_animation()
	do_behavior = false
	
func _on_interaction_finished() -> void:
	state = "idle"
	update_animation()
	do_behavior = true
	do_behavior_enabled.emit()
	#interaction_finished_override.call()

func _set_npc_resource(_npc : NPCResource) -> void:
	npc_resource = _npc

func run(_target : Vector2) -> void:
	#target = target
	velocity.x = 0# run_velocity
	#direction = global_position.direction_to(target)
