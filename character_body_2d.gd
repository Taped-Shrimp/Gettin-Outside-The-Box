extends CharacterBody2D
const GRAVITY = 800.0
const MOVE_SPEED = 500.0
var mic_volume := 0.0
var capture_effect: AudioEffectCapture
var movement_enabled := false
var recording := false
var sensitivity := 2.0
var recorded_samples: PackedVector2Array = []
var display_volume := 0.0
var base_scale: Vector2
var is_dead := false
var facing_left := false
var portal_instance = null
var portal_count := 0
var dialogue: Array = [
	"About 4 weeks after Where Is Tara....\n\n(click to continue)",
	"Charlotte got a sister, and trapped her in a box.\n\n(click to continue)",
	"So uhhh.. She has to get outside the box.\n\n(click to continue)",
	"Now go on.\n\n(click to continue)",
]
@onready var dialogue_label: Label = $CanvasLayer/Label
@onready var volume_bar: TextureProgressBar = $CanvasLayer/VolumeBar
@onready var sprite: Sprite2D = $Sprite2D
@onready var kill_rect: ColorRect = $CanvasLayer/ColorRect3
@onready var kill_label: Label = $CanvasLayer/Label2
@onready var kill_sprite: Sprite2D = $CanvasLayer/Sprite2D2
@onready var death_sound: AudioStreamPlayer = $DeathSound
@onready var tutorial_label: Label = $'/root/Node2D/Label3'
func _ready() -> void:
	add_to_group("player")
	$Camera2D.make_current()
	base_scale = sprite.scale
	kill_rect.visible = false
	kill_label.visible = false
	kill_sprite.visible = false
	tutorial_label.text = ""
	var bus_idx = AudioServer.get_bus_index("Microphone2")
	capture_effect = AudioServer.get_bus_effect(bus_idx, 0)
	$MicPlayer.stream = AudioStreamMicrophone.new()
	$MicPlayer.bus = "Microphone2"
	$MicPlayer.play()
	start_dialogue()
func start_dialogue() -> void:
	show_next_line(0)
func show_next_line(index: int) -> void:
	if index >= dialogue.size():
		dialogue_label.text = "*Make noise to jump\n*Use A/D to move\n*Go to the back of the house to change hat"
		movement_enabled = true
		await get_tree().create_timer(3.0).timeout
		dialogue_label.text = ""
		tutorial_label.text = "Make noise to get\nover the foundation"
		return
	dialogue_label.text = dialogue[index]
	while true:
		await get_tree().process_frame
		if Input.is_action_just_pressed("click"):
			break
	show_next_line(index + 1)
func _unhandled_input(event):
	if event.is_action_pressed("portal"):
		_place_portal()
func _make_portal_node(pos: Vector2) -> Area2D:
	var area = Area2D.new()
	var offset = Vector2(100 * (1 if not facing_left else -1), 400)
	area.global_position = pos + offset
	var source = get_node("/root/Node2D/Portal")
	var sprite2d = source.duplicate()
	sprite2d.visible = true
	sprite2d.position = Vector2.ZERO
	area.add_child(sprite2d)
	var col = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = sprite2d.texture.get_size()
	col.shape = shape
	area.add_child(col)
	var loop_sound = AudioStreamPlayer2D.new()
	loop_sound.stream = load("res://del.mp3")
	loop_sound.autoplay = true
	loop_sound.stream.loop = true
	area.add_child(loop_sound)
	var spawn_sound = AudioStreamPlayer2D.new()
	spawn_sound.stream = load("res://Portal.mp3")
	spawn_sound.autoplay = true
	area.add_child(spawn_sound)
	get_tree().current_scene.add_child(area)
	return area
func _place_portal():
	if portal_count >= 2:
		return
	if portal_instance == null:
		portal_instance = _make_portal_node(global_position)
		portal_instance.set_meta("player_pos", global_position)
		portal_count += 1
	else:
		var portal_a = portal_instance
		var portal_b = _make_portal_node(global_position)
		portal_b.set_meta("player_pos", global_position)
		portal_count += 1
		var pos_a = portal_a.get_meta("player_pos")
		var pos_b = portal_b.get_meta("player_pos")
		portal_instance = null
		portal_a.body_entered.connect(func(body):
			if body == self:
				global_position = pos_b
				portal_a.queue_free()
				portal_b.queue_free()
				portal_count = 0
		)
		portal_b.body_entered.connect(func(body):
			if body == self:
				global_position = pos_a
				portal_a.queue_free()
				portal_b.queue_free()
				portal_count = 0
		)
func die() -> void:
	if is_dead:
		return
	is_dead = true
	movement_enabled = false
	velocity = Vector2.ZERO
	if portal_instance != null:
		portal_instance.queue_free()
		portal_instance = null
	for i in AudioServer.bus_count:
		if AudioServer.get_bus_name(i) != "Microphone2":
			AudioServer.set_bus_mute(i, true)
	for node in get_tree().get_nodes_in_group("music"):
		if node is AudioStreamPlayer or node is AudioStreamPlayer2D:
			node.stop()
	death_sound.bus = "Master"
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), false)
	death_sound.play()
	var sprite_origin = kill_sprite.position
	kill_rect.modulate = Color(1.0, 1.0, 0.0, 1.0)
	kill_rect.visible = true
	kill_label.visible = false
	kill_sprite.visible = false
	var flash = create_tween()
	flash.tween_property(kill_rect, "modulate", Color(0.0, 0.0, 0.0, 1.0), 0.18)
	await flash.finished
	kill_sprite.position = Vector2(sprite_origin.x, sprite_origin.y - 600)
	kill_sprite.scale = Vector2(1.0, 1.0)
	kill_sprite.visible = true
	var drop = create_tween()
	drop.tween_property(kill_sprite, "position:y", sprite_origin.y, 0.18).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await drop.finished
	var squash = create_tween()
	squash.tween_property(kill_sprite, "scale", Vector2(1.6, 0.4), 0.07)
	squash.tween_property(kill_sprite, "scale", Vector2(0.7, 1.4), 0.07)
	squash.tween_property(kill_sprite, "scale", Vector2(1.15, 0.85), 0.06)
	squash.tween_property(kill_sprite, "scale", Vector2(1.0, 1.0), 0.06)
	await squash.finished
	kill_label.scale = Vector2(1.0, 1.0)
	kill_label.modulate.a = 1.0
	kill_label.visible = true
	var wiggle = create_tween()
	wiggle.tween_property(kill_label, "rotation", 0.15, 0.06)
	wiggle.tween_property(kill_label, "rotation", -0.15, 0.06)
	wiggle.tween_property(kill_label, "rotation", 0.1, 0.05)
	wiggle.tween_property(kill_label, "rotation", -0.1, 0.05)
	wiggle.tween_property(kill_label, "rotation", 0.0, 0.04)
	await wiggle.finished
	await get_tree().create_timer(0.3).timeout
	Input.action_release("click")
	while true:
		await get_tree().process_frame
		if Input.is_action_just_pressed("click"):
			break
	kill_label.rotation = 0.0
	kill_sprite.position = sprite_origin
	for i in AudioServer.bus_count:
		if AudioServer.get_bus_name(i) != "Microphone2":
			AudioServer.set_bus_mute(i, false)
	get_tree().change_scene_to_file("res://ABJHH-IPO9SRE'.tscn")
func _physics_process(delta: float) -> void:
	if is_dead:
		return
	velocity.y += GRAVITY * delta
	if not movement_enabled:
		move_and_slide()
		return
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * MOVE_SPEED
	if direction != 0:
		facing_left = direction < 0
	if capture_effect:
		var frames = capture_effect.get_frames_available()
		if frames > 0:
			var buffer = capture_effect.get_buffer(frames)
			if recording:
				recorded_samples.append_array(buffer)
			else:
				var peak := 0.0
				for sample in buffer:
					peak = max(peak, abs(sample.x), abs(sample.y))
				mic_volume = peak
				var amplified = mic_volume * sensitivity
				if amplified > 0.5:
					velocity.y = remap(amplified, 0.5, sensitivity, -300.0, -900.0)
				var new_value = clamp(remap(mic_volume, 0.0, 0.5, 0.0, 100.0), 0.0, 100.0)
				if new_value > display_volume:
					display_volume = new_value
	display_volume = max(display_volume - 5.0, 0.0)
	volume_bar.value = display_volume
	var stretch = base_scale.y + (display_volume / 100.0) * 0.2
	var x_scale = -base_scale.x if facing_left else base_scale.x
	sprite.scale = Vector2(x_scale, stretch)
	move_and_slide()
