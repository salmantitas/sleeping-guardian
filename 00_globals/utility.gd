extends Node

func distance_to_target_x(origin : Vector2, target : Vector2) -> float:
	return abs(origin.x - target.x)

func distance_to_target_y(origin : Vector2, target : Vector2) -> float:
	return abs(origin.y - target.y)

func unique_name(node : Node) -> String:
	var unique_name : String = ResourceUID.path_to_uid( node.owner.scene_file_path )
	unique_name += "/" + node.get_parent().name + "/" + node.name
	return unique_name
