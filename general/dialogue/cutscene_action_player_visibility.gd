@tool
class_name CutsceneActionPlayerVisibility extends CutsceneAction

@export var visibility : bool = true 

func _ready() -> void:
	pass

func play() -> void:
	GameData.player.visible = visibility
	finished.emit()
