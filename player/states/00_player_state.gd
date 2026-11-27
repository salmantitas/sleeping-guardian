class_name PlayerState 
extends Node

var player : Player
var next_state : PlayerState

#region /// state references
# references to all states

@onready var idle: PlayerState = %Idle
@onready var move: PlayerState = %Move
@onready var jump: PlayerState = %Jump
@onready var jump_peak: PlayerState = %JumpPeak
@onready var fall: PlayerState = %Fall
@onready var wall_jump: PlayerState = %WallJump
#@onready var crouch: PlayerState = %Crouch
@onready var ledge_grab: PlayerStateLedgeGrab = %LedgeGrab
#@onready var ledge_climb: PlayerStateLedgeClimb = %LedgeClimb
@onready var cutscene: PlayerState = %Cutscene
@onready var attack: PlayerState = %Attack
@onready var stun: PlayerStateStun = %Stun
@onready var death: PlayerStateDeath = %Death


#endregion

#region /// debug
var time_since_entered : float = 0
#endregion

func init() -> void:
	pass

func enter() -> void:
	print ("Enter: " + name)
	pass
	
func exit() -> void:
	pass

# Takes an input and determines which state to change to
func handle_input( _event : InputEvent ) -> PlayerState:
	return next_state

func process(_delta: float) -> PlayerState:
	return next_state

func physics_process(_delta: float) -> PlayerState:
	return next_state

func handle_ledge_grab() -> PlayerState:
	player.platform_climb_shape_cast.force_shapecast_update()
	
	player.raycast_ledge_left_down.force_raycast_update()
	player.raycast_ledge_left_up.force_raycast_update()
	player.raycast_ledge_right_down.force_raycast_update()
	player.raycast_ledge_right_up.force_raycast_update()
	
	if player.platform_climb_shape_cast.is_colliding():
		if player.sprite.flip_h: # Can add another if for grab key
			player.ledge_direction = Vector2.LEFT
		else:
			player.ledge_direction = Vector2.RIGHT
		return ledge_grab
	
	
	if player.raycast_ledge_left_down.is_colliding() and not player.raycast_ledge_left_up.is_colliding():
		if player.sprite.flip_h: # Can add another if for grab key
			player.ledge_direction = Vector2.LEFT
			return ledge_grab
	if player.raycast_ledge_right_down.is_colliding() and not player.raycast_ledge_right_up.is_colliding():
		if not player.sprite.flip_h: # Can add another if for grab key
			
			return ledge_grab
	return fall
