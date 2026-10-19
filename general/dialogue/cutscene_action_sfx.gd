@tool
class_name CutsceneActionSFX extends CutsceneAction

@export var track : AudioStream
#@export var reset_after_cutscene : bool = true

#var original_track : AudioStream

func _ready() -> void:
	pass

func play() -> void:
	#if reset_after_cutscene:
		#original_track = Audio.get_current_track()
		#DialogueSystem.finished.connect(_on_cutscene_finished)
	
	Audio.play_spatial_sound(track, Vector2.ZERO)
	#Audio.play_music(track)
	await get_tree().physics_frame
	finished.emit()

#func _on_cutscene_finished() -> void:
	#DialogueSystem.finished.disconnect(_on_cutscene_finished)
	#Audio.play_music(original_track)
