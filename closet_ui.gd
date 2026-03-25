extends Control
var hats = [
	"PinkPartyHat",
	"SombreroRed",
	"SombreroGreen",
	"SombreroYellow",
	"SparklePartyHat",
	"GoldPartyHat",
	"BlackFedora",
	"Cowboy",
	"GoldFedora",
	"America"
]
var current_hat: String = ""
var player: Node = null
var default_fling_power: float = 2000.0

func _ready():
	self.visible = false
	player = get_node_or_null("/root/Node2D/Player")
	for hat_name in hats:
		var btn = get_node_or_null("%s" % hat_name)
		if btn == null:
			continue
		btn.pressed.connect(_on_hat_button_pressed.bind(hat_name))

func _on_hat_button_pressed(h_name: String):
	var base_path: String = "/root/Node2D/Player/Sprite2D/"
	var selected_path: String = base_path + h_name
	var selected = get_node_or_null(selected_path)
	if selected == null:
		return
	var is_visible = selected.visible
	for h in hats:
		var n = get_node_or_null(base_path + h)
		if n:
			n.visible = false
		var label = get_node_or_null("Preview/%s" % h)
		if label:
			label.visible = false
	selected.visible = not is_visible
	var preview = get_node_or_null("Preview")
	if preview:
		if selected.visible:
			preview.texture = selected.texture
			preview.visible = true
		else:
			preview.visible = false
	var stats_label = get_node_or_null("Preview/%s" % h_name)
	if stats_label:
		stats_label.visible = selected.visible

func open_ui():
	self.visible = true
	var tween = create_tween()
	self.scale = Vector2(0, 0)
	tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)
	tween.tween_property(self, "scale", Vector2(0.95, 0.95), 0.05)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)
