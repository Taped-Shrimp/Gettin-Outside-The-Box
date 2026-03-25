extends AudioStreamPlayer
var stations = [
	{
		"name": "Outside The Box Radio",
		"tracks": [
			"res://weirddddddd.mp3",
			"res://johnny.mp3",
			"res://accent.mp3",
			"res://jazzy.mp3",
			"res://finanvial].mp3",
			"res://songgggg.mp3",
		],
		"song_names": [
			"Piper V2",
			"Jonny's Razors",
			"Charlotte's Italian  Accent",
			"A Four Pack Of Celery Costs $1.97 At Walmart",
			"My Financial Advisor",
			"Piper",
		]
	},
	{
		"name": "Charlotte the Basset\nHound's 24/7 Radio",
		"tracks": [
			"res://iwsoac.mp3",
			"res://Clouz.mp3"],
		"song_names": [
			"(I Was) Sittin' In A Chair",
			"Look At This Cave"
			]
	},
		{
		"name": "Tara the Chocolate\nLab's 24/7 Radio",
		"tracks": [
			"res://hereiam.mp3",
			],
		"song_names": [
			"Here Is Tara",
			]
	},
	{
			"name": "Taped Shrimp's\nOther Games Radio",
		"tracks": [
			"res://rok.mp3",
			"res://BANGER.mp3",
			"res://theme.mp3",
			"res://AHHHHHHHH.mp3",
			"res://Cloudsz.mp3",
			"res://Iacciddentylu.mp3",],
		"song_names": [
			"Most Generic Beat In The Wild West",
			"AHHH!!! THE WIGGLY GUY!!!!!",
			"Where Is Tara? Theme",
			"One Sad Song",
			"In Da Clouds",
			"I Accidently Turned My Dog Into A Giraffe; Now I'm In Debt and Have A Gambling Addiction",
			]
	},
	{
			"name": "Everything Radio",
		"tracks": [
			"res://songgggg.mp3",
			"res://weirddddddd.mp3",
			"res://johnny.mp3",
			"res://accent.mp3",
			"res://jazzy.mp3",
			"res://finanvial].mp3",
			"res://rok.mp3",
			"res://BANGER.mp3",
			"res://theme.mp3",
			"res://AHHHHHHHH.mp3",
			"res://Cloudsz.mp3",
			"res://Iacciddentylu.mp3",
			"res://iwsoac.mp3",
			"res://Clouz.mp3",
			"res://hereiam.mp3",
			
			],
		"song_names": [
			"Piper",
			"Piper V2",
			"Jonny's Razors",
			"Charlotte's Italian  Accent",
			"A Four Pack Of Celery Costs $1.97 At Walmart",
			"My Financial Advisor",
			"Most Generic Beat In The Wild West",
			"AHHH!!! THE WIGGLY GUY!!!!!",
			"Where Is Tara? Theme",
			"One Sad Song",
			"In Da Clouds",
			"I Accidently Turned My Dog Into A Giraffe; Now I'm In Debt and Have A Gambling Addiction",
			"(I Was) Sittin' In A Chair",
			"Look At This Cave",
			"Here Is Tara",
			]
			
	},
		{
			"name": "Charlotte's Podcast Radio",
		"tracks": [
			"res://charscarpodcast.mp3",
			
			],
		"song_names": [
			"Charlotte Unfiltered",
			]
			
	},
]
var current_station = 0
var last_song_index = -1
var play_news_next = true
func _ready():
	add_to_group("music")
	randomize()
	self.connect("finished", _on_track_finished)
	_update_station_label()
	_play_next_track()
func _process(_delta):
	if Input.is_action_just_pressed("change"):
		current_station = (current_station + 1) % stations.size()
		last_song_index = -1
		_update_station_label()
		_play_next_track()
func _on_track_finished():
	_play_next_track()
func _play_next_track():
	var station = stations[current_station]
	if station["tracks"].size() == 0:
		return
	if station["tracks"].size() == 1:
		last_song_index = 0
	else:
		var next_index = last_song_index
		while next_index == last_song_index:
			next_index = randi() % station["tracks"].size()
		last_song_index = next_index
	self.stream = load(station["tracks"][last_song_index])
	$Label2.text = station["song_names"][last_song_index]
	play_news_next = !play_news_next
	self.play()
func _update_station_label():
	$Label3.text = stations[current_station]["name"]
