extends CharacterBody2D

@export var speed = 300
var sprite_node
var movement_enabled = false

@onready var dialogue_label = $CanvasLayer/Label

var dialogue = [
	"Blorptastic quantum sandwiches are dancing again!",
	"The moon owes me three dollars, but I only accept invisible coins.",
	"Yesterday, I taught a toaster how to yodel in binary.",
	"Reality keeps buffering. Please insert more clouds.",
	"My favorite number smells like triangles.",
	"Once upon a pickle, a clock learned empathy.",
	"I was Charlotte 726 9+tomatoe=skeleton.",
    "Skibidi Toilet in Omaha mnbhjgv 676767."
]

func _ready():
	sprite_node = $Sprite
	$Camera2D.current = true
	start_dialogue()

func start_dialogue():
	show_next_line(0)

func show_next_line(index):
	if index >= dialogue.size():
		dialogue_label.text = "Use arrow keys to move."
		movement_enabled = true
		return
	dialogue_label.text = dialogue[index]
	var t = get_tree().create_timer(1.0)
	await t.timeout
	show_next_line(index + 1)

func _physics_process(_delta):
	if not movement_enabled:
		return
	var input_vector = Vector2.ZERO
	if Input.is_action_pressed("ui_left"):
		input_vector.x -= 1
		sprite_node.scale.x = -1
	elif Input.is_action_pressed("ui_right"):
		input_vector.x += 1
		sprite_node.scale.x = 1
	if Input.is_action_pressed("ui_up"):
		input_vector.y -= 1
	elif Input.is_action_pressed("ui_down"):
		input_vector.y += 1
	velocity = input_vector.normalized() * speed
	move_and_slide()
