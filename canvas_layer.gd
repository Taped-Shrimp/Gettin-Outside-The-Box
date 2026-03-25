extends CanvasLayer
@export var radio: AudioStreamPlayer
var file_dialog: FileDialog
var audio_player: AudioStreamPlayer
var monitor_player: AudioStreamPlayer
func _ready() -> void:
	audio_player = AudioStreamPlayer.new()
	audio_player.bus = "Microphone2"
	add_child(audio_player)
	
	monitor_player = AudioStreamPlayer.new()
	monitor_player.bus = "Master"
	add_child(monitor_player)
	
	file_dialog = FileDialog.new()
	file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_dialog.filters = ["*.mp3,*.ogg,*.wav ; Audio Files"]
	file_dialog.connect("file_selected", _on_file_selected)
	file_dialog.connect("canceled", _on_dialog_canceled)
	file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	add_child(file_dialog)
	
	$Button.connect("pressed", _on_button_pressed)
	$Label.visible = false
func _on_button_pressed() -> void:
	$Label.visible = true
	file_dialog.current_dir = OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)
	file_dialog.popup_centered(Vector2(800, 600))
func _on_dialog_canceled() -> void:
	$Label.visible = false
func _on_file_selected(path: String) -> void:
	$Label.visible = false
	if radio:
		radio.stream_paused = true
	var ext = path.get_extension().to_lower()
	var file = FileAccess.open(path, FileAccess.READ)
	var bytes = file.get_buffer(file.get_length())
	file.close()
	if ext == "mp3":
		var stream = AudioStreamMP3.new()
		stream.data = bytes
		audio_player.stream = stream
		audio_player.play()
		monitor_player.stream = stream
		monitor_player.play()
	elif ext == "ogg":
		var stream = AudioStreamOggVorbis.load_from_buffer(bytes)
		audio_player.stream = stream
		audio_player.play()
		monitor_player.stream = stream
		monitor_player.play()
	elif ext == "wav":
		var stream = AudioStreamWAV.new()
		stream.data = bytes
		audio_player.stream = stream
		audio_player.play()
		monitor_player.stream = stream
		monitor_player.play()
