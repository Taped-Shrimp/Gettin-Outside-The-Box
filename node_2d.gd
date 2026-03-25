extends Node2D

func _process(_delta):
	$Player/CanvasLayer/VolumeBar.value = remap($Player.mic_volume, 0, 0.5, 0, 100)
