# SoundManager.gd
# BY BIRA GM
extends Node

# Preload sound effects
var hurt_sound = preload("res://musics/SoundEffect/hit.mp3")  # Suara kena damage
var death_sound = preload("res://musics/SoundEffect/dead.mp3")  # Suara mati
var shoot_sound = preload("res://musics/SoundEffect/shot.mp3")  # Suara tembak
var coin_sound = preload("res://musics/SoundEffect/coin.wav")  # Suara dapat poin/coin

# Audio players pool untuk multiple sounds sekaligus
var audio_players: Array[AudioStreamPlayer] = []
var max_players := 10  # Max simultaneous sounds

func _ready():
	# Buat pool of audio players
	for i in range(max_players):
		var player = AudioStreamPlayer.new()
		add_child(player)
		audio_players.append(player)

func play_sound(sound: AudioStream, volume_db: float = 0.0):
	# Cari audio player yang available
	for player in audio_players:
		if not player.playing:
			player.stream = sound
			player.volume_db = volume_db
			player.play()
			return
	
	# Kalau semua sedang playing, paksa play di player pertama
	audio_players[0].stream = sound
	audio_players[0].volume_db = volume_db
	audio_players[0].play()

# Helper functions untuk masing-masing sound
func play_hurt():
	play_sound(hurt_sound, -5.0)

func play_death():
	play_sound(death_sound, 0.0)

func play_shoot():
	play_sound(shoot_sound, -8.0)

func play_coin():
	play_sound(coin_sound, -3.0)
