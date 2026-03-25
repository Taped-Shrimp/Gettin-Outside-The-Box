extends Button

const TARGET_URL = "https://docs.google.com/forms/d/e/1FAIpQLSchkM2E2CmFMO1VIT7HAfK1jDHHpG14cc-tCK_kir7KA2YxuQ/viewform?usp=header"

func _ready():
	pressed.connect(_on_pressed)

func _on_pressed():
	OS.shell_open(TARGET_URL)
