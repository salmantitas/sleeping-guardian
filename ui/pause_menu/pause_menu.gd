class_name PauseMenu
extends CanvasLayer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var quest_label: Label = $Control/QuestLabel
@onready var button: Button = $Control/Button

const TITLE_PATH : String = "uid://dypvcjc57tj61"

func _ready() -> void:
	animation_player.play("pause")
	quest_label.text = QuestManager.get_current_quest_text()
	button.pressed.connect(_on_button_pressed)
	button.grab_focus()
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		animation_player.play("unpause")
		await animation_player.animation_finished
		get_tree().paused = false
		queue_free()

func _on_button_pressed() -> void:
	SceneManager.transition_scene(TITLE_PATH, "", Vector2.ZERO, "top")
	
	await SceneManager.scene_entered
	get_tree().paused = false
	queue_free()
