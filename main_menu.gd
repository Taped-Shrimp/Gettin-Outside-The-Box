extends Node3D
@export var buttons: Array[Area3D] = []
@export var scenes: Array[String] = []
var selected_index = 0
var bob_tweens: Array[Tween] = []
const SUBMERGED_Y = -10.0
const RISEN_Y = 0.2
const BOB_AMOUNT = 0.08
const BOB_SPEED = 1.2
func _ready():
	set_process_input(false)
	bob_tweens.resize(buttons.size())
	for btn in buttons:
		btn.position.y = SUBMERGED_Y
	await get_tree().create_timer(0.3).timeout
	await _rise(selected_index)
	set_process_input(true)
func _input(event: InputEvent):
	if event.is_action_pressed("ui_right"):
		set_process_input(false)
		_scroll(1)
	elif event.is_action_pressed("ui_left"):
		set_process_input(false)
		_scroll(-1)
	elif event.is_action_pressed("ui_accept"):
		set_process_input(false)
		_activate()
func _scroll(direction: int) -> void:
	_stop_bob(selected_index)
	await _sink(selected_index)
	selected_index = (selected_index + direction + buttons.size()) % buttons.size()
	await _rise(selected_index)
	await get_tree().create_timer(0.3).timeout
	set_process_input(true)
func _rise(index: int) -> void:
	var btn = buttons[index]
	_trigger_drip(btn)
	var tween = create_tween()
	tween.tween_property(btn, "position:y", RISEN_Y, 1.0)\
		.set_ease(Tween.EASE_OUT)\
		.set_trans(Tween.TRANS_ELASTIC)
	await tween.finished
	_start_bob(index)
func _sink(index: int) -> void:
	var btn = buttons[index]
	var tween = create_tween()
	tween.tween_property(btn, "position:y", SUBMERGED_Y, 0.5)\
		.set_ease(Tween.EASE_IN)\
		.set_trans(Tween.TRANS_BACK)
	await tween.finished
func _start_bob(index: int) -> void:
	_stop_bob(index)
	var btn = buttons[index]
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(btn, "position:y", RISEN_Y + BOB_AMOUNT, BOB_SPEED)\
		.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property(btn, "position:y", RISEN_Y, BOB_SPEED)\
		.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	bob_tweens[index] = tween
func _stop_bob(index: int) -> void:
	if bob_tweens[index] != null:
		bob_tweens[index].kill()
		bob_tweens[index] = null
func _trigger_drip(btn: Area3D) -> void:
	var particles = btn.find_child("Drip", true, false)
	if particles is GPUParticles3D:
		particles.restart()
		particles.emitting = true
func _clear_saves() -> void:
	var dir = DirAccess.open("user://")
	if dir == null:
		return
	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if not dir.current_is_dir() and file_name.ends_with(".dat"):
			dir.remove(file_name)
		file_name = dir.get_next()
	dir.list_dir_end()
func _activate() -> void:
	if selected_index >= scenes.size():
		return
	_stop_bob(selected_index)
	await _sink(selected_index)
	if selected_index == 1:
		_clear_saves()
		await get_tree().create_timer(1.0).timeout
	var path = scenes[selected_index]
	if path == "":
		get_tree().quit()
	else:
		get_tree().change_scene_to_file(path)
