extends Area2D
func _ready() -> void:
	body_entered.connect(_on_body_entered)
func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		call_deferred("_disable")
func _disable() -> void:
	$'/root/Node2D/StaticBody2D3/CollisionShape2D'.disabled = true
	$'/root/Node2D/Label15'.visible = true
