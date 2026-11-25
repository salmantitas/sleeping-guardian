class_name CutsceneActionModulate extends CutsceneAction

@export var target_color : Color
@export var node : Node2D
@export var modify_self_modulate : bool = false
@export var duration : float
@export var delay : float

func play() -> void:
	#if target_color:
	var tween : Tween = create_tween()
	var property : String = ""
	
	if modify_self_modulate:
		property = "self_modulate"
	else:
		property = "modulate" 
	
	if delay > 0:
		await get_tree().create_timer(delay).timeout
		print(str(node.name, "1") )
	
	tween.tween_property(node, property, target_color, duration)
	print(str(node.name, "2") )
	tween.tween_callback(end_animation)

func end_animation() -> void:
	await get_tree().process_frame
	finished.emit()
	#return
