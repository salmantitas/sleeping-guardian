extends CanvasLayer

@onready var label: Label = $Label
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.animation_finished.connect(_on_animation_finished)
	label.text = str("Chapter ", GameData.current_chapter)

func _on_animation_finished(name : String) -> void:
	var next_scene_uid : String = GameData.get_next_scene_uid()
	SceneManager.transition_scene(next_scene_uid, "", Vector2.ZERO, "up")
