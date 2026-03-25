extends Skeleton2D

func _ready():
	for bone in get_children():
		if bone is PhysicalBone2D:
			bone.simulate_physics = true
