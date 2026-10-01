class_name NPCBehavior
extends Node2D

var npc : NPC

func _ready() -> void:
	var p : Node = get_parent()
	if p is NPC:
		npc = p as NPC
		npc.do_behavior_enabled.connect( start )

func start() -> void:
	pass

func set_idle() -> void:
	npc.state = "idle"
	npc.velocity = Vector2.ZERO
	npc.update_animation()	

func direction_to(target_position : Vector2) -> Vector2:
	var _direction : Vector2 = global_position.direction_to(target_position)
	if _direction.x > 0:
		return Vector2.RIGHT
	elif _direction.x < 0:
		return Vector2.LEFT
	
	return Vector2.ZERO
