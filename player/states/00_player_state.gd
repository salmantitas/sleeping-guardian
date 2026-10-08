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
@onready var crouch: PlayerState = %Crouch
@onready var cutscene: PlayerState = %Cutscene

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
