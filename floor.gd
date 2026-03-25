extends Area2D

func _physics_process(_delta: float) -> void:
	for body in get_overlapping_bodies():
		if body is CharacterBody2D:
			var fish = body
			var skeleton = fish.get_node("Skeleton2D")
			var bones = [
				skeleton.get_node("Head"),
				skeleton.get_node("Head/UpperTorso"),
				skeleton.get_node("Head/UpperTorso/LowerTorso"),
				skeleton.get_node("Head/UpperTorso/LowerTorso/TailFin"),
				skeleton.get_node("Head/UpperTorso/LowerTorso/Fin"),
				skeleton.get_node("Head/UpperTorso/Fin"),
			]
			var ang_vel_names = ["head_ang_vel", "upper_ang_vel", "lower_ang_vel", "tail_ang_vel", "fin_ang_vel", "fin2_ang_vel"]
			var floor_y: float = global_position.y
			for i in bones.size():
				var bone = bones[i]
				var bone_y: float = bone.global_position.y
				if bone_y > floor_y:
					var penetration: float = bone_y - floor_y
					var push: float = penetration * 0.15
					fish.set(ang_vel_names[i], fish.get(ang_vel_names[i]) - push * sign(bone.rotation + 0.001))
