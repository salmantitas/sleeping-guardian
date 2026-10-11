class_name DamageComponent
extends Node

@export var color : Color = Color(18.892, 18.892, 18.892)
@export var duration : float = 0.5

var tween : Tween

func _ready() -> void:
	if owner is Enemy:
		owner.was_hit.connect( _modulate_node )
	else:
		for c in owner.get_children():
			if c is DamageArea:
				c.damage_taken.connect(_modulate_node)

# Modulate node if hit
func _modulate_node( _a : AttackArea) -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	
	owner.modulate = color
	tween.tween_property(owner, "modulate", Color.WHITE, duration)
