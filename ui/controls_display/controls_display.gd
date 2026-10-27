extends CanvasLayer

const CHAPTER_DISPLAY : String = "uid://bhli2i0di8bvg"

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var control_scheme: ControlsScheme = $ControlScheme

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.animation_finished.connect(_on_animation_finished)
	control_scheme.back_button.hide()
	control_scheme.reset_button.hide()

func _on_animation_finished(name : String) -> void:
	var next_scene_uid : String = CHAPTER_DISPLAY
	SceneManager.transition_scene(next_scene_uid, "", Vector2.ZERO, "up")
