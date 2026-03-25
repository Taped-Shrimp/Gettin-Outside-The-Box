extends Button

var delay := 0.6

func _ready():
	pressed.connect(_go)

func _go():
	disabled = true
	get_tree().change_scene_to_file("res://MainMenu.tscn")
