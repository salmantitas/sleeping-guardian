class_name DecisionEngineBoss1
extends DecisionEngine

# Included in DecisionEngine
# var enemy : Enemy
# var current_state : EnemyState
# var blackboard : Blackboard
#@onready var idle: ESIdle = %Idle
@onready var relocate: ESRelocate = %Relocate
@onready var death: ESDeath = %Death
@onready var arm_barrage: ESAttackArmBarrage = %ArmBarrage
@onready var ground_break: ESGroundBreak = %GroundBreak
@onready var root_strike: ESAttack = %RootStrike
@onready var recovery: ESRecovery = %Recovery

var just_initialized : bool = true
var queue_ground_break : bool = false

func _ready() -> void:
	await super() # Maintains important setup code & timing
	# Implement your scripts here
	pass

func decide() -> EnemyState:
	#print("Deciding")
	# Example decision
	
	if just_initialized:
		just_initialized = false
		return recovery
	
	if blackboard.damage_source:
		if blackboard.health <= 0:
			return death
		else:
			
			#if PlayerHud.boss_hp.value <= 0.5:
				#queue_ground_break = true
			#queue_relocate = true
			#print("queue relocate")
			return relocate
			pass
		
	if current_state is ESDeath or not blackboard.can_decide:
		return null
		
	#if queue_ground_break:
		#queue_ground_break = false
		#return ground_break
	
	if relocate.can_enter():
		return relocate
	
	if blackboard.edge_detected:
		enemy.change_direction(-blackboard.dir)

	#if enemy.state_machine.prev_state == arm_barrage:
		#return recovery

	if blackboard.target:
		if arm_barrage.can_enter():
			return arm_barrage
	
	#else:
		#print("No target")
	
		#if root_strike.can_enter():
			#return root_strike
	
	#return arm_barrage
	#return relocate
	return recovery # default state
	
