class_name ESGroundBreak
extends EnemyState

func enter() -> void:
	start()
	blackboard.damage_source = null
	
func exit() -> void:
	blackboard.set_can_decide(true)

func physics_update( delta : float ) -> void:
	timer += delta
	if timer >= duration:
		blackboard.set_can_decide(true)

func start() -> void:
	enemy.play_animation(anim_name if anim_name else "ground_break")
	duration = enemy.animation.current_animation_length
	timer = 0
	blackboard.set_can_decide(false)

func run_cooldown() -> void:
	await get_tree().create_timer(cooldown).timeout
	on_cooldown = false
