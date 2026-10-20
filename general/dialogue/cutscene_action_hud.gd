class_name CutsceneActionHUD extends CutsceneAction

@export var life : bool = true

func play() -> void:
	PlayerHud.lives_container.visible = life	
	end_animation()

func end_animation() -> void:
	await get_tree().process_frame
	finished.emit()
