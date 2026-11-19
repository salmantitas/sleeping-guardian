@tool
class_name CutsceneActionPlayerAnimation extends CutsceneAction

@export var anim : String = ""

func _ready() -> void:
	pass

func play() -> void:
	GameData.player.animation_player.play(anim)
	
	await GameData.player.animation_player.animation_finished
	
	finished.emit()
