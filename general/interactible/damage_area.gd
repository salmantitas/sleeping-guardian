class_name DamageArea
extends Area2D

signal damage_taken

@export var audio : AudioStream

func _ready() -> void:
	monitorable = true
	monitoring = false

func take_damage( attack_area : AttackArea ) -> void:
	print("taking damage: ", attack_area.damage)
	damage_taken.emit ( attack_area )
	if audio:
		Audio.play_spatial_sound( audio, global_position )
	VisualEffects.hit_dust(global_position)

func make_invulnerable( duration : float = 1 ) -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false
	await get_tree().create_timer(1).timeout
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true

func start_invulnerable() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	
func end_invulnerable() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
