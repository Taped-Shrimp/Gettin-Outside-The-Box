extends Label
var charlotte = [
	"What do you want",
	"NOW WHAT",
	"What is it",
	"hmmmmmm",
	"I have access to your microphone",
	"WHAT",
	"WHAT DO YOU NEED NOW",
	"WHAT DO YOU NEED"
]
var index := 0
func _ready():
	text = charlotte[randi() % charlotte.size()]
func _process(_delta):
	var _mouse_pos = get_viewport().get_mouse_position()
	var _viewport_size = get_viewport_rect().size
