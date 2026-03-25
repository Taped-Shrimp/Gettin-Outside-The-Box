extends Area2D
const SAVE_PATH := "user://Pinkh_party_hat_dunlockded.dat"
const HAT_DISMISSED_PATH := "user://Pinhk_party_hat_dismissed.dat"
func _ready():
	body_entered.connect(_on_body_entered)
	if FileAccess.file_exists(SAVE_PATH):
		_apply_unlock()
		_disable_area()
		if FileAccess.file_exists(HAT_DISMISSED_PATH):
			_hide_canvas_hat()
func _on_body_entered(body):
	if body.name == "Player":
		FileAccess.open(SAVE_PATH, FileAccess.WRITE).close()
		FileAccess.open(HAT_DISMISSED_PATH, FileAccess.WRITE).close()
		_apply_unlock()
		_disable_area()
		await get_tree().create_timer(3.0).timeout
		_hide_canvas_hat()
func _disable_area():
	hide()
	set_deferred("monitoring", false)
	set_deferred("monitorable", false)
	for child in get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", true)
func _apply_unlock():
	get_node("/root/Node2D/ClosetUI/PinkPartyHat").visible = true
	var hat_layer = get_node("/root/Node2D/Player/CanvasLayer/PinkPartyHat")
	for child in hat_layer.get_children():
		if child is CanvasItem:
			child.visible = true
func _hide_canvas_hat():
	var hat_layer = get_node("/root/Node2D/Player/CanvasLayer/PinkPartyHat")
	for child in hat_layer.get_children():
		if child is CanvasItem:
			child.visible = false
