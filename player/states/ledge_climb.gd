class_name PlayerStateLedgeClimb 
extends PlayerState

const LEDGE_FINAL_POS_X : float = 10
const LEDGE_FINAL_POS_Y : float = -20
var ledge_grab_final_position : Vector2 = Vector2.ZERO

func init() -> void:
	pass

func enter() -> void:
	player.velocity = Vector2.ZERO
	player.gravity_multiplier = 0
	
	if player.raycast_ledge_left_down.is_colliding():
		player.ledge_direction = Vector2.LEFT
	if player.raycast_ledge_right_down.is_colliding():
		player.ledge_direction = Vector2.RIGHT
		
	ledge_grab_final_position = Vector2(LEDGE_FINAL_POS_X * player.ledge_direction.x, LEDGE_FINAL_POS_Y)
	player.animation_player.animation_finished.connect(_on_animation_finished)
	player.animation_player.play("ledge_climb")
	#player.jump_count = 0
	#player.dash_count = 0
	
func exit() -> void:
	player.gravity_multiplier = 1
	player.animation_player.animation_finished.disconnect(_on_animation_finished)

# Takes an input and determines which state to change to
func handle_input( event : InputEvent ) -> PlayerState:
	#if (event.is_action_pressed("dash")) and player.can_dash():
		#return dash
		
	#if (event.is_action_pressed("attack")):
		#return attack
		
	if (event.is_action_pressed("jump")):
		return jump
		
	#if (event.is_action_pressed("action")) and player.can_morph():
		#return morph
	return null

func process(_delta: float) -> PlayerState:
	#if player.direction.x != 0:
		#return move
	#elif player.direction.y > 0.5:
		#return crouch
	return null

func physics_process(_delta: float) -> PlayerState:
	##player.velocity.x = move_toward(player.velocity.x, player.direction.x * player._get_move_speed(), player._get_deceleration())
	#
	#if player.is_on_floor() == false:
		#return fall
		
	return null

func _on_animation_finished(_name : String) -> void:
	#if name == "climb":
	print(player.global_position)
	player.global_position += ledge_grab_final_position
	print(player.global_position)
	player.change_state(idle)
