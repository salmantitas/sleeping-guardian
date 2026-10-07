class_name QuestItem
extends Sprite2D

@export var quest_prerequisite : int = -1
@export var anim_name : String = ""
@export var request_camera_focus : bool = false

@export var freeing_condition : Array[int]

func _ready() -> void:
	QuestManager.quest_updated.connect(_on_quest_updated)
	
func _on_quest_updated() -> void:
	if quest_prerequisite == -1:
		return
	
	if quest_prerequisite == QuestManager.main_quest_index:
		if request_camera_focus:
			request_camera()
	
	#if quest_prerequisite == QuestManager.main_quest_index - 1:
		#if anim_name != "":
			#GameData.player.animation_player.play(anim_name)
		#
		#queue_free()
	
	elif freeing_condition.has(QuestManager.main_quest_index):
		if anim_name != "":
			GameData.player.animation_player.play(anim_name)
		queue_free()
	
func request_camera(focus_time : float = 1, pan_time : float = 1) -> void:
	CameraController.request_camera(self, focus_time, pan_time)
