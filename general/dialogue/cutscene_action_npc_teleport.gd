@tool
class_name CutsceneActionNPCTeleport extends CutsceneAction

@export var npc : NPC

@export_enum("none", "left", "right") var finished_direction : String = "none"  

var target_location : Vector2 = Vector2.ZERO
var move_direction : Vector2 = Vector2.ZERO

func _ready() -> void:
	target_location = global_position

func play() -> void:
	if npc:
		npc.process_mode = Node.PROCESS_MODE_ALWAYS
		npc.global_position = target_location
		npc.update_direction(target_location + get_facing_direction())
		npc.process_mode = Node.PROCESS_MODE_INHERIT
		
	await get_tree().process_frame
	finished.emit()

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.RED)
		draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )

func get_facing_direction() -> Vector2:
	match finished_direction:
		"left":
			return Vector2.LEFT
		"right":
			return Vector2.RIGHT
		_:
			return Vector2.LEFT
