extends AudioStreamPlayer2D

var news_tracks = [
	"res://breathnews.wav",
	"res://airplane.wav",
	"res://chocking.wav",
	"res://escaped.wav",
	"res://ihearvoicesinmyhead.wav",
	"res://washin.wav",
	"res://Did you know that this video is sponsored by raid shadow legends.wav"
]
var song_tracks = [
	"res://song.wav",
	"res://whereistar.wav",
]
var song_names = [
	"I Don't Know What To Call This Song\nBy Taped Shrimp",
	"Where Is Tara Remix\nBy Taped Shrimp",
]
var play_news_next = true
var last_song_index = -1

func _ready():
	randomize()
	self.connect("finished", _on_track_finished)
	_play_next_track()

func _on_track_finished():
	_play_next_track()

func _play_next_track():
	if play_news_next:
		var index = randi() % news_tracks.size()
		self.stream = load(news_tracks[index])
		$Label2.text = "News"
	else:
		var next_index = last_song_index
		while next_index == last_song_index:
			next_index = randi() % song_tracks.size()
		last_song_index = next_index
		self.stream = load(song_tracks[last_song_index])
		$Label2.text = song_names[last_song_index]
	play_news_next = !play_news_next
	self.play()
