class_name QuestDoor
extends QuestItem

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_quest_updated() -> void:
	if QuestManager.main_quest_index == quest_prerequisite:
		CameraController.camera_in_position.connect(_play_anim)
		request_camera()
		

func _play_anim() -> void:
	animation_player.play("opening")
	animation_player.queue("open")
	CameraController.camera_in_position.disconnect(_play_anim)
