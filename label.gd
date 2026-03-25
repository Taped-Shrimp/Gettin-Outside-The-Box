extends Node
var sequence := [KEY_D]
var current_index := 0
func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == sequence[current_index]:
			current_index += 1
			if current_index >= sequence.size():
				self.visible=false
