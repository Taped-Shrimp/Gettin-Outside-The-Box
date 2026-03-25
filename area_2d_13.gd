extends Area2D

@onready var radio = $'/root/Node2D/Player/CanvasLayer/Radio/radio'
var forced := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		forced = true
		radio.current_station = 0
		radio.last_song_index = 5
		radio.stream = load("res://finanvial].mp3")
		radio.get_node("Label2").text = "My Financial Advisor"
		radio.get_node("Label3").text = "Outside The Box Radio"
		radio.play()

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		forced = false

func _process(_delta: float) -> void:
	if not forced:
		return
	if not radio.playing:
		radio.stream = load("res://finanvial].mp3")
		radio.get_node("Label2").text = "My Financial Advisor"
		radio.play()
	if Input.is_action_just_pressed("change"):
		radio.current_station = 0
		radio.last_song_index = 5
		radio.stream = load("res://finanvial].mp3")
		radio.get_node("Label2").text = "My Financial Advisor"
		radio.get_node("Label3").text = "Outside The Box Radio"
		radio.play()
