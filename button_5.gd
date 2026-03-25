extends Button

const TARGET_URL = "https://sites.google.com/view/tapedshrimpvids/home"

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	OS.shell_open(TARGET_URL)
