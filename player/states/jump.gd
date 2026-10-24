class_name PlayerStateJump
extends PlayerState

@export var jump_velocity : float = 250

@export var audio : AudioStream = load("uid://b5ggeegk427pv")
@export var pitch_shift : float = 0.1
#const AUDIO_JUMP = preload("uid://dbrjtobxxoni2")

func init() -> void:
	pass

func enter() -> void:
	if player.is_on_floor():	
		Audio.play_spatial_sound(audio, player.global_position, pitch_shift)
		#VisualEffects.jump_dust( player.global_position )
	#else:
		#VisualEffects.hit_dust( player.global_position )
	player.animation_player.play("jump")
	player.animation_player.pause()
	
	do_jump()
	#player.add_debug_indicator(Color.LIME_GREEN)
	
	if player.previous_state == fall and not Input.is_action_pressed("jump"):
		await get_tree().physics_frame
		player.velocity.y *= 0.5
		player.change_state(fall)
	
func exit() -> void:
	#player.add_debug_indicator(Color.YELLOW)
	pass

# Takes an input and determines which state to change to
func handle_input( event : InputEvent ) -> PlayerState:
	#if (event.is_action_pressed("dash")) and player.can_dash():
		#return dash
		
	if (event.is_action_pressed("attack") and player.sword_pivot.visible):
		#if player.ground_slam and Input.is_action_pressed("down"):
			#return ground_slam
		return attack
		
	if event.is_action_released("jump"):
		if player.velocity.y < 0:
			player.velocity.y *= 0.5
		return fall
	
	#if event.is_action_pressed("jump"):
		#player.get_wall_direction()
		#if player.wall_direction != Vector2.ZERO:
			#return wall_jump
	
	#if (event.is_action_pressed("action")) and player.can_morph():
		#return morph
	return next_state

func process(_delta: float) -> PlayerState:
	
	set_jump_frame();
	return next_state

func physics_process(_delta: float) -> PlayerState:
	#var ledge_grab_state : PlayerState = handle_ledge_grab()
	
	if player.is_on_floor():
		return idle
	#elif ledge_grab_state != fall:
		#player.velocity = Vector2.ZERO
		#return ledge_grab_state
	elif player.velocity.y >= 0:
		return fall
	
	player.velocity.x = player.direction.x * player._get_move_speed()
	
	return next_state
	
func do_jump() -> void:
	#if player.jump_count > 0:
		#if player.double_jump == false:
			#return
		#elif player.jump_count > 1:
			#return
	
	#player.jump_count += 1
	player.velocity.y = -jump_velocity
	Audio.play_spatial_sound(audio, player.global_position, pitch_shift)

func set_jump_frame() -> void:
	return
	var frame : float = remap(player.velocity.y, -jump_velocity, 0.0, 0.0, 0.5)
	player.animation_player.seek(frame, true)
