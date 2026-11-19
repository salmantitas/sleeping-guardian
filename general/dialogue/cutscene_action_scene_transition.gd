class_name CutsceneActionSceneTransition extends CutsceneAction

@export_file("*.tscn") var target_level : String = ""


func play() -> void:
	#DialogueSystem.force_finish()
	
	SceneManager.transition_scene(target_level, "", Vector2.ZERO, "up")
	
	await get_tree().process_frame
	finished.emit()
	
