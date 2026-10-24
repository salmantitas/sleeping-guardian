class_name EnemyState
extends Node

@export var anim_name : String
@export var duration : float = 0
@export var cooldown : float = 0

var timer : float = 0
var on_cooldown : bool = false

var state_machine : EnemyStateMachine
var enemy : Enemy
var blackboard : Blackboard

func enter() -> void: pass
func re_enter() -> void: pass
func exit() -> void: pass
func physics_update( _delta : float ) -> void: pass
func can_enter() -> bool: return not on_cooldown
