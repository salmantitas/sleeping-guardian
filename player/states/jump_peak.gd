class_name PlayerStateJumpPeak 
extends PlayerState

@export_range(0, 0.1, 0.01, "prefer_slider") var peak_time : float = 0.04
var peak_timer : float = 0

func init() -> void:
	pass

func enter() -> void:
	pass
	
func exit() -> void:
	pass

# Takes an input and determines which state to change to
func handle_input( event : InputEvent ) -> PlayerState:
	return null

func process(_delta: float) -> PlayerState:
	
	return null

func physics_process(_delta: float) -> PlayerState:
	peak_timer += _delta
	player.gravity_multiplier = 0
	player.velocity.y = 0
	
	if peak_timer >= peak_time:
		print("Exit: " + name)
		peak_timer = 0
		return fall
	
	print("Timer: ", peak_timer, "Max Time: ", peak_time)
	return null
