extends CanvasLayer

var current_scene_uid : String = ""

const TITLE_SCREEN_UID = "uid://dypvcjc57tj61"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func transition_scene( new_scene : String, target_area : String, player_offset : Vector2, dir : String) -> void:
	# todo:
	
	get_tree().change_scene_to_file(new_scene)
	
	# todo:
