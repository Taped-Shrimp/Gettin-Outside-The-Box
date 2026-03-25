extends RichTextLabel
var charlotte = [
	#etc- 11
	"In the logos, TapedShrimp is spelled TApedSHrimp.",
	"Wooo!1!!1!!!!!111!!",
	"Takin' dem pictures",
	"You live at 3301 W 48th Pl, Chicago, IL 60632!",
	"IM GOING TO LOSE IT",
	"Made in Unreal",
	"Made in GDevelop",
	"Made in Frostbite",
	"Made in Visual Studio 2022",
	"Made in Python",
	"HOW IS GODOT PRONOUNCED GUH-DOE?",
	#names- 11
	"John Jon Johnson",
	"Gary",
	"Charlotte!",
	"Go, Joe.",
	"PlyRORO",
	"BestWorstPlayer2",
	"By TapedShrimp",
	"By EA",
	"By Microsoft",
	"By Frontier",
	"By Bad Ideas Productions",
	#one word- 6
	"Reconsillyation",
	"Moooo",
	"Lalala",
	"Rawr.",
	"UwU",
	"143 − 75 = ?",
	#also try- 3
	"Also try Limp Knight",
	"Also try... uhhhhhhh... that one mushroom game",
	"Also try The Salesman!",
]
var time = 0.0
var base_font_size = 16
var index := 0
var fade_dir := -1.0
var alpha := 1.0
@export var follow_speed = 0.5
@export var movement_range = 30.0
var base_position := Vector2.ZERO
func _ready():
	text = charlotte[randi() % charlotte.size()]
	base_font_size = get_theme_font_size("normal_font_size")
	modulate.a = 1.0
	base_position = position
func _process(delta):
	time += delta
	var pulse = 1.0 + sin(time * 5.0) * 0.1
	add_theme_font_size_override("normal_font_size", int(base_font_size * pulse))
	var mouse_pos = get_viewport().get_mouse_position()
	var viewport_size = get_viewport_rect().size
	var offset_x = ((mouse_pos.x / viewport_size.x) - 0.5) * movement_range
	var offset_y = ((mouse_pos.y / viewport_size.y) - 0.5) * movement_range
	var target_pos = base_position + Vector2(offset_x, offset_y)
	position = position.lerp(target_pos, follow_speed * delta)
