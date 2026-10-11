extends Node

func distance_to_target_x(origin : Vector2, target : Vector2) -> float:
	return abs(origin.x - target.x)

func distance_to_target_y(origin : Vector2, target : Vector2) -> float:
	return abs(origin.y - target.y)
