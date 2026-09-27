extends Sprite2D

var fill_to_default : Vector2

var val = 0
var vibration_vector : Vector2
@export var vibration_rate : float = 1
@export var fill_to_max : Vector2 = Vector2(1,0)
@export var fill_to_min : Vector2 = Vector2(0.9,0.1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fill_to_default = (fill_to_max + fill_to_min)/2
	vibration_vector = (fill_to_max - fill_to_min)/2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	val += vibration_rate
	vibration()

func vibration() -> void:
	var gradient_texture : GradientTexture2D = $".".texture as GradientTexture2D
	var fill_factor : float = sin(deg_to_rad(val))
	var fill_vector : Vector2 = fill_factor * vibration_vector
	#print( fill_factor )
	print( fill_vector )
	gradient_texture.fill_to = fill_to_default + fill_vector
	
