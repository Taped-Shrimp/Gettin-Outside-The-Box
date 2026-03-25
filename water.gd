extends Node
func _ready():
	$'AnimationPlayer'.play("KeyAction")
	$'AnimationPlayer'.animation_finished.connect(func(_anim): $'AnimationPlayer'.play("KeyAction"))
