extends Label
func _ready():
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 4.0)
