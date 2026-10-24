class_name PlayerStateMove 
extends PlayerState

@export var audio_timer : float = 0.4
@export var audio_time : float = 0
@export var audio : AudioStream = load("uid://bmcug4mpn1cek")
@export var pitch_shift : float = 0.1

func init() -> void:
	player.walk_toggled_signal.connect(_on_walk_toggled)

func enter() -> void:
	audio_time = 0
	Audio.play_spatial_sound(audio, player.global_position, pitch_shift)
	
	_on_walk_toggled()
	#player.animation_player.play(anim)
	
func exit() -> void:
	pass

# Takes an input and determines which state to change to
func handle_input( event : InputEvent ) -> PlayerState:
	#if (event.is_action_pressed("dash")) and player.can_dash():
		#return dash
		
	if (event.is_action_pressed("attack") and player.sword_pivot.visible):
		return attack
		
	if (event.is_action_pressed("jump")):
		return jump
	
	#if (event.is_action_pressed("action")) and player.can_morph():
		#return morph
	return next_state

func process(delta: float) -> PlayerState:
	audio_time += delta / (player.walk_speed / player._get_move_speed() )
	
	if audio_time >= audio_timer:
		audio_time = 0
		Audio.play_spatial_sound(audio, player.global_position, pitch_shift)
	
	if player.direction.x == 0:
		return idle
	elif player.direction.y > 0.5:
		return crouch
	return next_state

func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = player.direction.x * player._get_move_speed()
	#player.velocity.x = move_toward(player.velocity.x, player.direction.x * player._get_move_speed(), player._get_acceleration())
	
	if player.is_on_floor() == false:
		return fall
		
	return next_state

func _on_walk_toggled() -> void:
	var anim : String = "walk"
	if player.walk_toggled:
		anim = "walk"
	else:
		anim = "run"
	if player.current_state == self:
		player.animation_player.play(anim)
