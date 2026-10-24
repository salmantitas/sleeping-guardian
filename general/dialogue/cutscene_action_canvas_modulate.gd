class_name CutsceneActionCanvasModulate extends CutsceneAction

@export var canvas_modulate : CanvasModulate
@export var duration : float
@export var target_color : Color

func play() -> void:
	if target_color:
		var tween : Tween = create_tween()
		tween.tween_property(canvas_modulate, "color", target_color, duration)
	
	end_animation()

func end_animation() -> void:
	finished.emit()
	return
