@tool

class_name NPC
extends CharacterBody2D

var state : String = "idle"
var direction : Vector2 = Vector2.LEFT
var direction_name : String = "left"

@export var run_velocity : float = 100
@export var gravity_affected : bool = true

@export var npc_resource : NPCResource : set = _set_npc_resource

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
func _ready() -> void:
	setup_npc()
	if Engine.is_editor_hint():
		return
	gather_interactibles()
	#behavior

func setup_npc() -> void:
	if npc_resource:
		if sprite_2d:
			sprite_2d.texture = npc_resource.sprite

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and gravity_affected:
		velocity += get_gravity() * delta
		
	move_and_slide()

func update_animation() -> void:
	animation_player.play("idle")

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
	#state
	#velocity
	#animation
	#behavior = false
	
func _on_interaction_finished() -> void:
	pass
	#state
	#animation
	#behavior = true
	#behavior

func _set_npc_resource(_npc : NPCResource) -> void:
	npc_resource = _npc

func run(_direction : Vector2 = direction, time : float = 1) -> void:
	velocity.x = run_velocity
	if direction != _direction:
		direction = _direction
		
	await get_tree().create_timer(time).timeout
	velocity.x = 0
