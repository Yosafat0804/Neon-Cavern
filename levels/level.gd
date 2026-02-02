#BY BIRA GM
extends Node2D

@onready var camera: Camera2D = $Player/Camera2D

func _ready() -> void:
	# Auto detect level
	var scene_path = get_tree().current_scene.scene_file_path
	
	if "level_1" in scene_path:
		SceneManager.set_current_scene("Level1")
	elif "level_2" in scene_path:
		SceneManager.set_current_scene("Level2")
	elif "level_3" in scene_path:
		SceneManager.set_current_scene("Level3")
	
	# Register camera untuk shake system
	if camera:
		CameraShake.register_camera(camera)
	
	MusicManager.play_game_music()
	
	# Connect player signals
	var player := get_node_or_null("Player")
	if player:
		player.died.connect(_on_player_died)

func _on_player_died() -> void:
	# Heavy shake saat mati
	CameraShake.shake_heavy(0.6)
	
	# Delay sedikit sebelum pindah ke death scene
	await get_tree().create_timer(0.3).timeout
	GameManager.to_death_scene()

# Fungsi ini dipanggil saat level selesai (misal dari goal/finish area)
func _on_level_completed() -> void:
	var current_level = SceneManager.current_scenes
	
	if current_level == "Level3":
		# Kalau Level 3 selesai, langsung ke End scene
		SceneManager.transition_to_scene("End")
	elif current_level == "Level1":
		SceneManager.transition_to_scene("Level2")
	elif current_level == "Level2":
		SceneManager.transition_to_scene("Level3")
