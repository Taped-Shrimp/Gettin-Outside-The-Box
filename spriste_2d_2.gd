extends Sprite2D
const HOLD_FRAMES = 5
var base_scale: Vector2
var base_position: Vector2
var frame_counter: int = 0
func _ready():
	base_scale = scale
	base_position = position
	_snap_random()
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 4.0)
func _process(_delta):
	frame_counter += 1
	if frame_counter >= HOLD_FRAMES:
		frame_counter = 0
		_snap_random()
func _snap_random() -> void:
	position.y = base_position.y + randf_range(-0.15, 0.35)
	rotation = randf_range(-0.25, 0.25)
	var sx = randf_range(0.65, 1.35)
	var sy = 2.0 - sx
	scale = Vector2(base_scale.x * sx, base_scale.y * sy)
