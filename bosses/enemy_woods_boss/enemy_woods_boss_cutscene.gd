class_name EnemyCutscene
extends EnemyWoodsBoss

signal impacted

func setup() -> void:
	for c in get_children():
		if c is AnimationPlayer and not animation:
			animation = c
		elif c is Sprite2D and not sprite:
			sprite = c
		
func _physics_process(delta: float) -> void:
	if affected_by_gravity:
		velocity += get_gravity() * delta
	move_and_slide()

func change_direction( new_dir : float) -> void:
	if sprite:
		if new_dir < 0:
			sprite.flip_h = true
		elif new_dir > 0:
			sprite.flip_h = false

func _get_configuration_warnings() -> PackedStringArray:
	var warnings : PackedStringArray = []
	
	if not find_children("*", "AnimationPlayer", false):
		warnings.append("Requires an AnimationPlayer")
	if not find_children("*", "Sprite2D", false):
		warnings.append("Requires an Sprite2D")
	return warnings

func impact_effect() -> void:
	impacted.emit()
	super()
