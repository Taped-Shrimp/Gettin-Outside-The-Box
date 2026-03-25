extends VSlider
var is_dragging = false
func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	self.drag_started.connect(_on_drag_started)
	self.drag_ended.connect(_on_drag_ended)
	self.value_changed.connect(_on_volume_changed)
	load_volume()
func _on_drag_started():
	is_dragging = true
func _on_drag_ended(_value_changed):
	is_dragging = false
func _on_volume_changed(_value):
	var radio = get_parent().get_parent().get_node("radio")
	if radio:
		radio.volume_db = linear_to_db(value / 100.0)
	save_volume(value)
func save_volume(_value):
	var save_file = FileAccess.open("user://radio.save", FileAccess.WRITE)
	if save_file:
		save_file.store_var(value)
		save_file.close()
func load_volume():
	if FileAccess.file_exists("user://radio.save"):
		var save_file = FileAccess.open("user://radio.save", FileAccess.READ)
		if save_file:
			var loaded_value = save_file.get_var()
			self.value = loaded_value
			var radio = get_parent().get_parent().get_node("radio")
			if radio:
				radio.volume_db = linear_to_db(loaded_value / 100.0)
			save_file.close()
