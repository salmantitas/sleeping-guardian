@tool
class_name CutsceneActionSFX extends CutsceneAction

@export var track : AudioStream

func _ready() -> void:
	pass

func play() -> void:
	
	Audio.play_spatial_sound(track)
	await get_tree().physics_frame
	finished.emit()

#func _on_cutscene_finished() -> void:
	#DialogueSystem.finished.disconnect(_on_cutscene_finished)
	#Audio.play_music(original_track)
