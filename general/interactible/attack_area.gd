class_name AttackArea
extends Area2D

signal attacked

@export var damage : float = 1 
var size : Vector2 = Vector2.ZERO
#@onready var hitstop: Hitstop = $Hitstop

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_calculate_size()
	
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_body_entered)
	visible = false
	monitorable = false
	monitoring = false
	
	#if hitstop:
		#hitstop


func _on_body_entered( body : Node2D) -> void:
	if body is DamageArea:
		body.take_damage(self)
		attacked.emit()

func activate( duration : float = 0.1 ) -> void:
	set_active()
	await get_tree().create_timer(duration).timeout
	set_active(false)

func set_active( value : bool = true ) -> void:
	monitoring = value
	visible = value

func flip(direction_x : float) -> void:
	if direction_x > 0:
		scale.x = 1
	elif direction_x < 0:
		scale.x = -1

func _calculate_size() -> void:
	for c in get_children():
		if c is CollisionShape2D:
			var shape : RectangleShape2D = c.shape as RectangleShape2D
			size = shape.size
