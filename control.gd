extends Control

const SETTINGS_PATH = "user://settings.cfg"
static var volume: float = -1.0
static var graphics: float = -1.0
static var fullscreen: bool = false
static var prev_window_mode = DisplayServer.WINDOW_MODE_WINDOWED
static var loaded: bool = false
var config = ConfigFile.new()
var initializing = true

@onready var volume_slider = $Slider2
@onready var graphics_slider = $Slider
@onready var fullscreen_check = $CheckBox
@onready var back_button = $VBox/BackButton

func _ready():
	if not get_tree().root.has_node("SettingsPersist"):
		var node = Node.new()
		node.name = "SettingsPersist"
		node.set_script(null)
		get_tree().root.add_child(node)
		get_tree().root.child_entered_tree.connect(func(_n): apply_settings())
	volume_slider.value_changed.connect(_on_volume_changed)
	graphics_slider.value_changed.connect(_on_graphics_changed)
	fullscreen_check.toggled.connect(_on_fullscreen_toggled)
	back_button.pressed.connect(func(): get_tree().change_scene_to_file("res://MainMenu.tscn"))
	graphics_slider.min_value = 0.1
	graphics_slider.max_value = 1.0
	graphics_slider.step = 0.01
	if not loaded:
		config.load(SETTINGS_PATH)
		volume = config.get_value("audio", "volume", 0.5)
		graphics = config.get_value("video", "graphics", 1.0)
		fullscreen = config.get_value("video", "fullscreen", false)
		loaded = true
	volume_slider.value = volume
	graphics_slider.value = graphics
	fullscreen_check.button_pressed = fullscreen
	apply_settings()
	initializing = false

func apply_settings():
	AudioServer.set_bus_volume_db(0, linear_to_db(volume))
	get_viewport().scaling_3d_scale = graphics
	if graphics < 0.5:
		get_tree().root.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	else:
		get_tree().root.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR

func save():
	config.set_value("audio", "volume", volume)
	config.set_value("video", "graphics", graphics)
	config.set_value("video", "fullscreen", fullscreen)
	config.save(SETTINGS_PATH)

func _on_volume_changed(value):
	if initializing:
		return
	volume = value
	AudioServer.set_bus_volume_db(0, linear_to_db(value))
	save()

func _on_graphics_changed(value):
	if initializing:
		return
	graphics = value
	get_viewport().scaling_3d_scale = value
	if value < 0.5:
		get_tree().root.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	else:
		get_tree().root.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR
	save()

func _on_fullscreen_toggled(pressed):
	if initializing:
		return
	fullscreen = pressed
	if pressed:
		prev_window_mode = DisplayServer.window_get_mode()
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(prev_window_mode)
	save()
