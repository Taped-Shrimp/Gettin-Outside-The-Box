extends Sprite3D

const HOLD_FRAMES = 5

var frame_counter: int = 0

func _ready():
	_snap_random()

func _process(_delta):
	frame_counter += 1
	if frame_counter >= HOLD_FRAMES:
		frame_counter = 0
		_snap_random()

func _snap_random() -> void:
	rotation.z = randf_range(-0.25, 0.25)
