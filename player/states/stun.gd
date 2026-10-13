class_name PlayerStateStun
extends PlayerState

@export var knockback_strength : float = 1000
@export var knockback_duration : float = 0.05
var vel_x : float = 0

@export var move_speed : float = 100
@export var invulnerable_duration : float = 0.5

var stun_duration : float = 0
var timer : float = 0
@onready var damage_area: DamageArea = %DamageArea

@export var audio : AudioStream

func init() -> void:
	damage_area.damage_taken.connect( _on_damage_taken )

func enter() -> void:
	player.animation_player.play("stun")
	timer = 0
	stun_duration = player.animation_player.current_animation_length
	damage_area.make_invulnerable( invulnerable_duration )
	Audio.play_spatial_sound(audio, player.global_position)
	VisualEffects.camera_shake(2)
	
func exit() -> void:
	pass

# Takes an input and determines which state to change to
func handle_input( _event : InputEvent ) -> PlayerState:
	return null

func process(delta: float) -> PlayerState:
	timer += delta
	if timer >= stun_duration:
		#if player.hp <= 0:
			#pass
			#return death
		return idle
	return null
	
func physics_process(_delta: float) -> PlayerState:
	if timer <= knockback_duration:
		player.velocity.x = vel_x
	else:
		player.velocity.x = 0
	return null

func _on_damage_taken( attack_area : AttackArea ) -> void:
	#if player.current_state == death:
		#return
		
	player.change_state(self)
	if attack_area.global_position.x < player.global_position.x:
		vel_x = 1.0 * knockback_strength
	else:
		vel_x = -1.0 * knockback_strength
