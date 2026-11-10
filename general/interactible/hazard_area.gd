class_name HazardArea
extends AttackArea

func _ready() -> void:
	super()
	visible = true
	monitoring = true

func deactivate( duration : float = 0.1 ) -> void:
	set_active(false)
	await get_tree().create_timer(duration).timeout
	set_active()

func _calculate_size() -> void:
	pass
