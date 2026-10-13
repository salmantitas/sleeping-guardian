class_name CutsceneActionSceneTransition extends CutsceneAction

@export_file("*.tscn") var target_level : String = ""
@export var target_area_name : String = "LevelTransition"


func play() -> void:
	SceneManager.transition_scene(target_level, target_area_name, Vector2.ZERO, "up")
	
	await get_tree().process_frame
	finished.emit()
