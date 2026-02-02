#DeathScene by BIRA GM
extends CanvasLayer


func _on_play_button_pressed() -> void:
	HealthManager._reset_health()
	SceneManager.transition_to_scene(SceneManager.current_scenes)
	layer = 0
	print("Scene Reloaded")


func _on_exit_button_pressed() -> void:
	GameManager.return_to_main_menu()
