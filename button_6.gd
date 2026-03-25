extends Button

const TARGET_URL = "https://sites.google.com/view/tapedshrimpstuff/stuff"

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	OS.shell_open(TARGET_URL)
