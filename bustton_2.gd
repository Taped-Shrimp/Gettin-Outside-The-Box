extends Button

const TARGET_URL = "https://docs.google.com/forms/d/e/1FAIpQLSeiNOHUg9yNuYoJ2Dbk7SasKi2OjGUTKB-kJIZcK8lycCIFBQ/viewform?usp=header"

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	OS.shell_open(TARGET_URL)
