class_name PlayerStateLedgeGrab 
extends PlayerState

const ledge_release_x_nudge : int = 1
const ledge_release_y_nudge : int = 5

var corner_grab_position : Vector2 = Vector2.ZERO
var ledge_grab_snap_position : Vector2 = Vector2.ZERO


func init() -> void:
	pass

func enter() -> void:
	player.velocity = Vector2.ZERO
	player.gravity_multiplier = 0
	
	player.animation_player.play("ledge_grab")
	
	if player.collision_map == null:
		return
	
	var _tile_size : Vector2i = player.collision_map.tile_set.tile_size
	var _tile_size_correction : Vector2 = (_tile_size/2) as Vector2
	var _collision_point : Vector2
	var _tile_coordinates : Vector2
	
	if player.ledge_direction == Vector2.LEFT:
		if player.raycast_ledge_left_down.is_colliding():
			_collision_point = player.raycast_ledge_left_down.get_collision_point()
			_tile_coordinates = player.collision_map.local_to_map(_collision_point)
			corner_grab_position = player.collision_map.map_to_local(_tile_coordinates) - _tile_size_correction
	
	if player.ledge_direction == Vector2.RIGHT:
		if player.raycast_ledge_right_down.is_colliding():
			_collision_point = player.raycast_ledge_right_down.get_collision_point()
			_tile_coordinates = player.collision_map.local_to_map(_collision_point)
			corner_grab_position = player.collision_map.map_to_local(_tile_coordinates) - _tile_size_correction
	
	if player.platform_climb_shape_cast.is_colliding():
		_collision_point = player.platform_climb_shape_cast.get_collision_point(0)
		_tile_coordinates = player.collision_map.local_to_map(_collision_point)
		_tile_size_correction = Vector2(16,1) / 2
		corner_grab_position = player.collision_map.map_to_local(_tile_coordinates) - _tile_size_correction
	
	ledge_grab_snap_position = Vector2(corner_grab_position.x + player.ledge_direction.x * -1, corner_grab_position.y + 6)
	#player.global_position = ledge_grab_snap_position + Vector2(0,20)
	
func exit() -> void:
	player.gravity_multiplier = 1

# Takes an input and determines which state to change to
func handle_input( event : InputEvent ) -> PlayerState:
	if event.is_action_pressed("down"):
		player.global_position += Vector2(ledge_release_x_nudge * player.ledge_direction.x * -1, ledge_release_y_nudge)
		return fall
		
	if event.is_action_pressed("jump"):
		player.global_position += Vector2(ledge_release_x_nudge * player.ledge_direction.x * -2, ledge_release_y_nudge)
		return jump
	
	#if event.is_action_pressed("up"):
		#return ledge_climb
	
	#if (event.is_action_pressed("dash")) and player.can_dash():
		#return dash
		
	#if (event.is_action_pressed("attack")):
		#return attack
		
	#if (event.is_action_pressed("jump")):
		#return jump
		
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
		
	return null
