extends ColorRect
var elapsed := 0.0
const DURATION := 5.0
var waiting := true
var wait_elapsed := 0.0
func _ready():
	modulate = Color(0, 0, 0)
func _process(delta):
	if waiting:
		wait_elapsed += delta
		if wait_elapsed >= 5.0:
			waiting = false
		return
	if elapsed < DURATION:
		elapsed += delta
		var t = clamp(elapsed / DURATION, 0.0, 1.0)
		modulate = Color(t, t, t)
