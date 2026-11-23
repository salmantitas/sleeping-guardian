class_name DecisionEngineFast
extends DecisionEngineBasic

# Included in DecisionEngine
# var enemy : Enemy
# var current_state : EnemyState
# var blackboard : Blackboard
@onready var wander: ESWander = %Wander
@onready var stun: ESStun = %Stun
@onready var death: ESDeath = %Death
@onready var chase: ESChase = %Chase
@onready var attack: ESAttack = %Attack
@onready var recovery: ESRecovery = %Recovery
@onready var idle: ESIdle = %Idle

func _ready() -> void:
	await super() # Maintains important setup code & timing
	# Implement your scripts here
	pass

func decide() -> EnemyState:
	# Example decision
	if blackboard.damage_source:
		if blackboard.health <= 0:
			return es_death
		else:
			return es_stun
	
	if current_state is ESDeath or not blackboard.can_decide:
		return null
	
	if blackboard.edge_detected:
		enemy.change_direction(-blackboard.dir)
	
	#if enemy.state_machine.prev_state == attack:
		#return recovery
	
	if blackboard.target:
		if attack.can_enter():
			return attack
		if chase.can_enter():
			return chase
		else:
			return idle
	
	if wander.can_enter():
		return wander
	return idle # default state
