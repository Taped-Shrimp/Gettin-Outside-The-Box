extends Label

func _process(_delta):
	if $"/root/Node2D/ClosetUI/GoldPartyHat".visible: self.text = ""
