extends Button

const TARGET_URL = "https://www.youtube.com/watch?v=dQw4w9WgXcQ&list=RDdQw4w9WgXcQ&start_radio=1"

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	OS.shell_open(TARGET_URL)
