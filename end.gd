extends Node

func _ready():
	await get_tree().create_timer(45.0).timeout
	get_tree().change_scene_to_file("res://MainMenu.tscn")
