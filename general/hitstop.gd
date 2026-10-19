class_name Hitstop
extends Node

@export var time_scale : float = 0.1
@export var duration : float = 0.1

func _ready() -> void:
	var p : Node2D = get_parent()
	
	if p == null:
		return
		
	if p is AttackArea:
		p.attacked.connect(_activate_hitstop)
	
	if p is DamageArea:
		p.damage_taken.connect(_activate_hitstop_2)

func _activate_hitstop() -> void:
	if duration <= 0:
		return
	
	Engine.time_scale = time_scale
	
	await get_tree().create_timer(duration, true, false, true).timeout	
	Engine.time_scale = 1

func _activate_hitstop_2(_a : AttackArea) -> void:
	_activate_hitstop()
