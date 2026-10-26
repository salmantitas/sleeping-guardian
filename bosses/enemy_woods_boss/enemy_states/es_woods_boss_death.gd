class_name ESWoodsBossDeath
extends ESDeath

func enter() -> void:
	enemy.play_animation( anim_name if anim_name else "death")
	Audio.play_spatial_sound(audio, enemy.global_position)
	
	duration = enemy.animation.current_animation_length
	timer = 0
	_calculate_velocity(blackboard.damage_source)
	blackboard.damage_source = null
	blackboard.can_decide = false
	
	await enemy.animation.animation_finished
	enemy.was_killed.emit()
	enemy.queue_free()
