extends Button

func _process(_delta):
	var hat_names = [
		"PinkPartyHat",
		"SombreroRed",
		"SombreroGreen",
		"SombreroYellow",
		"SparklePartyHat",
		"GoldPartyHat",
		"BlackFedora",
		"Cowboy",
		"GoldFedora",
	]
	
	var all_visible = true
	for hat in hat_names:
		var node = get_parent().get_node_or_null(hat)
		if node == null or not node.visible:
			all_visible = false
			break
	
	visible = all_visible
	
	if all_visible:
		var label = get_parent().get_node_or_null("Label2")
		if label:
			label.queue_free()
