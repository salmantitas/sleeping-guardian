class_name DecisionEngineBoss1
extends DecisionEngine

# Included in DecisionEngine
# var enemy : Enemy
# var current_state : EnemyState
# var blackboard : Blackboard
@onready var idle: ESIdle = %Idle
@onready var relocate: ESRelocate = %Relocate
@onready var death: ESDeath = %Death
@onready var arm_barrage: ESAttackArmBarrage = %ArmBarrage

func _ready() -> void:
	await super() # Maintains important setup code & timing
	# Implement your scripts here
	pass

func decide() -> EnemyState:
	# Example decision
	if blackboard.damage_source:
		if blackboard.health <= 0:
			return death
	
	if current_state is ESDeath or not blackboard.can_decide:
		return null
	
	if blackboard.edge_detected:
		enemy.change_direction(-blackboard.dir)

	if blackboard.target:
		if arm_barrage.can_enter():
			return arm_barrage
	
	if relocate.can_enter():
		print("Relocate")
		return relocate
			
	return idle # default state
