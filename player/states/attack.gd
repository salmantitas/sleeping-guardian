class_name PlayerStateAttack 
extends PlayerState

@export var combo_time_window : float = 0.4
@export var speed_factor : float = 1
@export var move_speed_curve : Curve

@export var audio : AudioStream
@export var pitch_shift : float = 0.4

var timer : float = 0
var combo : int = 0

@onready var sword_pivot: Node2D = $"../../SwordPivot"
@onready var attack_sprite: Sprite2D = $"../../AttackSprite"

func init() -> void:
	attack_sprite.hide()

func enter() -> void:
	sword_pivot.hide()
	do_attack()
	player.animation_player.animation_finished.connect(_on_animation_finished)
	
func exit() -> void:
	sword_pivot.show()
	timer = 0
	combo = 0
	player.animation_player.animation_finished.disconnect(_on_animation_finished)
	next_state = null
	attack_sprite.hide()
	
# Takes an input and determines which state to change to
func handle_input( event : InputEvent ) -> PlayerState:
	if (event.is_action_pressed("attack")):
		timer = combo_time_window
	#if (event.is_action_pressed("dash")) and player.can_dash():
		#return dash
	
	if (event.is_action_pressed("jump")):
		if player.is_on_floor():
			return jump
	
	#if (event.is_action_pressed("action")) and player.can_morph():
		#return morph
	return null

func process(delta: float) -> PlayerState:
	timer -= delta
	return next_state

func physics_process(_delta: float) -> PlayerState:
	
	#if player.animation_player.current_animation == "attack":
	var anim_time : float = player.animation_player.current_animation_position
	#var anim_length : float = player.animation_player.current_animation_length
	
	#print(str(anim_time, anim_length))
	if move_speed_curve:
		var sample : float = move_speed_curve.sample(anim_time)
		speed_factor = sample
	
		#if anim_time >= 0.1 and anim_time < 0.2:
			#player.controls_frozen = true
		#else:
			#player.controls_frozen = false
	
	player.velocity.x = player.direction.x * player._get_move_speed() * speed_factor
	return null

func do_attack() -> void:
	var anim_name : String = "attack"
	#if combo > 0:
		#anim_name = "attack_2"
	attack_sprite.show()
	player.animation_player.play(anim_name)
	player.attack_area.activate(0.3)
	Audio.play_spatial_sound(audio, player.global_position, pitch_shift)

func _on_animation_finished(_name : String) -> void:
	if timer > 0:
		combo = wrapi(combo + 1, 0, 2)
		do_attack()
	else:
		if player.is_on_floor():
			next_state = idle
		else:
			next_state = fall
