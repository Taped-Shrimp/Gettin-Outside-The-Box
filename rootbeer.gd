extends Node
var sequence := [KEY_D]
var current_index := 0
func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == sequence[current_index]:
			current_index += 1
			if current_index >= sequence.size():
				$'Drink'.play()
				await get_tree().create_timer(2.0).timeout
				get_parent().get_node('RootbeerDrink').visible = true
				self.visible = false
				current_index = 0
				await get_tree().create_timer(13.0).timeout
				get_parent().get_node('RootbeerDrink').visible = false
				self.visible = true
		else:
			current_index = 0
