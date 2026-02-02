extends Node

@onready var music_stream_player: AudioStreamPlayer = $MusicPlayer


func play_music(stream: AudioStream) -> void:
	if music_stream_player.stream == stream:
		return
	
	music_stream_player.stream = stream
	music_stream_player.play()

func play_game_music() -> void:
	play_music(load("res://musics/Adventure11.wav"))

func play_main_menu_music() -> void:
	play_music(load("res://musics/Adventure10.wav"))
