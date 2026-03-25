extends CharacterBody2D

const GRAVITY = 800.0
const SPEED = 150.0
const ATTACK_INTERVAL := 1.5
const MAX_PLAYER_HITS := 3

var health := 3
var player_hit_count := 0
var attack_cooldown := 0.0
var player_touching := false
var touching_player = null

func _ready() -> void:
	$Area2D.body_entered.connect(_on_contact)
	$Area2D.body_exited.connect(_on_exit)

func _on_contact(body: Node) -> void:
	if not body.is_in_group("player"):
		return
	player_touching = true
	touching_player = body
	if attack_cooldown <= 0.0:
		attack_cooldown = ATTACK_INTERVAL
		player_hit_count += 1
		flash_red(body.get_node("Sprite2D"))
		if player_hit_count >= MAX_PLAYER_HITS:
			body.die()

func _on_exit(body: Node) -> void:
	if body.is_in_group("player"):
		player_touching = false
		touching_player = null

func _process(_delta: float) -> void:
	if player_touching and touching_player != null and Input.is_action_just_pressed("click"):
		take_damage()

func take_damage() -> void:
	health -= 1
	flash_red($Sprite2D)
	if health <= 0:
		$'/root/Node2D/CanvasLayer/GETOUT'.visible = true
		$'/root/Node2D/Free'.monitoring = true
		$'/root/Node2D/Free'.monitorable = true
		$'/root/Node2D/CanvasLayer/GETOUT2'.visible=false
		queue_free()

func flash_red(sprite: Sprite2D) -> void:
	sprite.modulate = Color(1.0, 0.0, 0.0)
	var t = create_tween()
	t.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0), 0.3)

func _physics_process(delta: float) -> void:
	velocity.y += GRAVITY * delta
	attack_cooldown -= delta
	var p = get_tree().get_first_node_in_group("player")
	if p == null:
		move_and_slide()
		return
	var dir = sign(p.global_position.x - global_position.x)
	velocity.x = dir * SPEED
	if dir != 0:
		$Sprite2D.flip_h = dir < 0
	move_and_slide()
