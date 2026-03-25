extends Area2D

var sound_stream
var slide_stream
var active_bodies = {}
var slide_audio = null
var slide_played = false
const GRACE_FRAMES = 5

func _ready():
	sound_stream = $AudioStreamPlayer.stream
	slide_stream = $Slide.stream
	$AudioStreamPlayer.queue_free()
	$Slide.queue_free()

func _physics_process(_delta):
	var player = null
	for b in get_overlapping_bodies():
		if b.name == "Player":
			player = b
			break
	
	if not player:
		active_bodies.clear()
		stop_slide()
		return
	
	var seen = {}
	for i in player.get_slide_collision_count():
		var collider = player.get_slide_collision(i).get_collider()
		if collider is StaticBody2D:
			seen[collider] = true
	
	for body in seen.keys():
		if not active_bodies.has(body):
			var audio = AudioStreamPlayer.new()
			audio.stream = sound_stream
			audio.autoplay = true
			add_child(audio)
			audio.finished.connect(audio.queue_free)
		active_bodies[body] = GRACE_FRAMES
	
	for body in active_bodies.keys():
		if not seen.has(body):
			active_bodies[body] -= 1
			if active_bodies[body] <= 0:
				active_bodies.erase(body)
	
	if seen.size() > 0:
		start_slide()
	else:
		stop_slide()

func start_slide():
	if slide_played:
		return
	slide_played = true
	slide_audio = AudioStreamPlayer.new()
	slide_audio.stream = slide_stream
	slide_audio.autoplay = true
	add_child(slide_audio)
	slide_audio.finished.connect(slide_audio.queue_free)

func stop_slide():
	slide_played = false
	if slide_audio != null:
		slide_audio.queue_free()
		slide_audio = null
