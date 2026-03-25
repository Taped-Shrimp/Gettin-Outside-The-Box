extends Node

@onready var camera_3d = get_node("/root/Node2D/Camera3D")
@onready var camera_2d = get_node("/root/Node2D/Player/Camera2D")

func _process(_delta):
	var pos2d = camera_2d.get_screen_center_position()
	camera_3d.position.x = pos2d.x * 0.1
	camera_3d.position.y = -pos2d.y * 0.1
