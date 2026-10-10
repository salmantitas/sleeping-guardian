class_name DecisionEngineBasic
extends DecisionEngine

func _ready() -> void:
	await super() # Maintains important setup code & timing
	# Implement your scripts here
	pass
	
# Included in DecisionEngine
# var enemy : Enemy
# var current_state : EnemyState
# var blackboard : Blackboard
@onready var es_idle: EnemyState = %Idle
@onready var es_stun: EnemyState = %Stun
@onready var es_death: EnemyState = %Death

func decide() -> EnemyState:
	if blackboard.damage_source:
		if blackboard.health <= 0:
			return es_death
		else:
			return es_stun
	
	if current_state is ESDeath or not blackboard.can_decide:
		return null
	
	if blackboard.edge_detected:
		enemy.change_direction(-blackboard.dir)
	
	return es_idle # default state
