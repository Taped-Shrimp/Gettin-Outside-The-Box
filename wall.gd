extends Area2D

var sound_stream
var active_bodies = {}
const GRACE_FRAMES = 5

func _ready():
	sound_stream = $AudioStreamPlayer.stream
	$AudioStreamPlayer.queue_free()

func _physics_process(_delta):
	var player = null
	for b in get_overlapping_bodies():
		if b.name == "Player":
			player = b
			break
	
	if not player:
		active_bodies.clear()
		return
	
	var seen = {}
	for i in player.get_slide_collision_count():
		var collider = player.get_slide_collision(i).get_collider()
		if collider is StaticBody2D:
			seen[collider] = true
	
	for body in seen.keys():
		if not active_bodies.has(body):
			var audio = AudioStreamPlayer2D.new()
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
