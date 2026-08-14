extends Node

var selected_level = 0
var highest_unlocked_level = 1

var music_player

func _ready():
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	music_player.pause_mode = Node.PAUSE_MODE_PROCESS
	music_player.volume_db = -20

	var music = load("res://SFX/Water Game Background Music.mp3")
	music_player.stream = music
	music_player.play()
