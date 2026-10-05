class_name PlayerState 
extends Node

var player : Player
var next_state : PlayerState

#region /// state references
# references to all states

@onready var idle: Node = %Idle
@onready var move: Node = %Move
@onready var jump: Node = %Jump
@onready var fall: Node = %Fall
@onready var crouch: Node = %Crouch
@onready var cutscene: PlayerStateCutscene = %Cutscene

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
