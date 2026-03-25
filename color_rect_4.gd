extends ColorRect
var elapsed := 0.0
const DURATION := 0.1
var waiting := true
var wait_elapsed := 0.0
func _ready():
	modulate.a = 0.0
func _process(delta):
	if waiting:
		wait_elapsed += delta
		if wait_elapsed >= 5.0:
			waiting = false
		return
	if elapsed < DURATION:
		elapsed += delta
		modulate.a = clamp(elapsed / DURATION, 0.0, 1.0)
