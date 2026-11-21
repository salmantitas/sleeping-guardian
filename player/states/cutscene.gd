class_name PlayerStateCutscene 
extends PlayerState

func init() -> void:
	DialogueSystem.started.connect(_on_cutscene_started)
	DialogueSystem.finished.connect(_on_cutscene_finished)
	CameraController.camera_pan_started.connect(_on_cutscene_started)
	CameraController.camera_pan_ended.connect(_on_cutscene_finished)

func enter() -> void:
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	player.controls_frozen = true
	player.animation_player.play("idle")
	player.gravity_multiplier = fall.fall_gravity_multiplier
	#player.jump_count = 0
	#player.dash_count = 0
	
func exit() -> void:
	player.controls_frozen = false
	player.process_mode = Node.PROCESS_MODE_INHERIT

# Takes an input and determines which state to change to
func handle_input( _event : InputEvent ) -> PlayerState:
	
	return null

func process(_delta: float) -> PlayerState:
	player.velocity.x = 0
	
	return null

func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = 0
		
	return next_state

func _on_cutscene_started() -> void:
	player.change_state(self)

func _on_cutscene_finished() -> void:
	player.change_state(idle)
