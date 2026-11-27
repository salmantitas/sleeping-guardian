class_name EnemyWoodsBoss
extends Enemy

@export var attack_audio : AudioStream
@export var jump_audio : AudioStream

@onready var arm_pivot: Node2D = $ArmPivot

func intro_jump() -> void:
	pass

func change_direction( new_dir : float) -> void:
	blackboard.dir = -new_dir
	direction_changed.emit( -new_dir )
	if sprite:
		if -new_dir < 0:
			sprite.flip_h = true
			#arm_pivot.scale.x = -new_dir
		elif -new_dir > 0:
			sprite.flip_h = false
			#arm_pivot.scale.x = -new_dir

func _on_damage_taken( a : AttackArea ) -> void:
	blackboard.damage_source = a
	blackboard.health -= a.damage
	if blackboard.health <= 0:
		damage_area.queue_free()
		hazard_area.queue_free()
		#was_killed.emit()
	was_hit.emit( a )

func impact_effect(strength : float = 5) -> void:
	VisualEffects.camera_shake(strength)

func play_impact_audio() -> void:
	Audio.play_spatial_sound(attack_audio)
