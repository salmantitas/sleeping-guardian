@tool
class_name CutsceneActionEnemySpawn extends CutsceneAction

@export var enemy_path : String
@export var enemy_root : Node2D
@export var override_sensor : bool = false

var target_location : Vector2 = Vector2.ZERO

func _ready() -> void:
	target_location = global_position

func play() -> void:
	if enemy_path != "":
		
		var enemy : Enemy = load(enemy_path).instantiate()
		enemy.global_position = target_location
		enemy_root.add_child(enemy)
		
		if override_sensor:
			enemy.override_sensor()
	
	await get_tree().physics_frame
	finished.emit()

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle( Vector2.ZERO, 3, Color.RED)
		draw_circle( Vector2.ZERO, 10, Color(1, 0,0,0.5), false, 1.0 )
