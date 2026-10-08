class_name PlayerStateWallJump  
extends PlayerState

#var last_wall_direction : Vector2 = Vector2.ZERO
#var should_enable_wall_kick : bool = false
#
#func init() -> void:
	#pass
#
#func enter() -> void:
	##player.animation_player.play("wall_jump")
	#player.velocity.y = -player.wall_jump_velocity
	#last_wall_direction = player.wall_direction
	#should_only_jump_button_wall_kick(false)
	#
#func exit() -> void:
	#pass
#
## Takes an input and determines which state to change to
#func handle_input( event : InputEvent ) -> PlayerState:
	##if (event.is_action_pressed("dash")) and player.can_dash():
		##return dash
		#
	##if (event.is_action_pressed("attack")):
		##return attack
		#
	##if (event.is_action_pressed("jump")):
		##return jump
		#
	##if (event.is_action_pressed("action")) and player.can_morph():
		##return morph
	#return null
#
#func process(_delta: float) -> PlayerState:
	##if player.direction.x != 0:
		##return move
	##elif player.direction.y > 0.5:
		##return crouch
	#return null
#
#func physics_process(_delta: float) -> PlayerState:
	#player.get_wall_direction()
	#
	#handle_wall_kick_movement()
	#
	#if player.velocity.y >= player.wall_speed_y_peak:
		#return fall
	#
	#if player.wall_direction != last_wall_direction and player.wall_direction != Vector2.ZERO:
		#return fall
	#
	## update animation
	#
	#return next_state
#
#func should_only_jump_button_wall_kick(should_enable : bool) -> void:
	#should_enable_wall_kick = should_enable
	#if (should_enable):
		#if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
			#player.velocity.x = player.wall_h_speed_velocity * player.wall_direction.x * -1
		#else:
			#player.change_state(fall)
	#else:
		#player.velocity.x = player.wall_h_speed_velocity * player.wall_direction.x * -1
#
#func handle_wall_kick_movement() -> void:
	#if not Input.is_action_pressed("left") and not Input.is_action_pressed("right"):
		#player.velocity.x = move_toward(player.velocity.x, 0, player.wall_kick_acceleration)
		#print("Wall Jump")
	#else:
		#if last_wall_direction == Vector2.LEFT and Input.is_action_pressed("right"):
			#print("Wall Kick Right")
			#horizontal_movement()
		#elif last_wall_direction == Vector2.RIGHT and Input.is_action_pressed("left"):
			#print("Wall Kick Left")
			#horizontal_movement()
	#
#func handle_wall_jump_end() -> void:
	#if player.velocity.y >= player.wall_speed_y_peak:
		#player.change_state(fall)
	#
	#if player.wall_direction != last_wall_direction and player.wall_direction != Vector2.ZERO:
		#player.change_state(fall)
#
#func horizontal_movement() -> void:
	#if player.direction.x != 0:
		#player.velocity.x = move_toward(player.velocity.x, player.direction.x * player._get_move_speed(), player.wall_kick_acceleration)
	#else:
		#player.velocity.x = move_toward(player.velocity.x, player.direction.x * player._get_move_speed(), player.wall_kick_deceleration)
