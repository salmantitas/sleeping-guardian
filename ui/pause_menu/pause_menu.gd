class_name PauseMenu
extends CanvasLayer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var quest_label: Label = $Control/QuestLabel

func _ready() -> void:
	animation_player.play("pause")
	quest_label.text = QuestManager.get_current_quest_text()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		animation_player.play("unpause")
		await animation_player.animation_finished
		get_tree().paused = false
		queue_free()
