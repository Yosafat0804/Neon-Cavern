#GmeManager
extends Node

var main_menu_screen := preload("res://ui/main_menu_screen.tscn")
var pause_menu_screen := preload("res://ui/pause_menu_screen.tscn")
var death_menu_screen := preload("res://ui/death_screen.tscn")

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color(0.44, 0.12, 0.53, 1.0))
	SettingsManager.load_settings()


# =========================
# GAME FLOW
# =========================

func start_game() -> void:
	get_tree().paused = false
	SceneManager.transition_to_scene("Level1")


func return_to_main_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_packed(main_menu_screen)


func exit_game() -> void:
	get_tree().quit()


# =========================
# PAUSE SYSTEM
# =========================

func pause_game() -> void:
	if get_tree().paused:
		return

	get_tree().paused = true
	var pause_menu := pause_menu_screen.instantiate()
	get_tree().get_root().add_child(pause_menu)


func continue_game() -> void:
	get_tree().paused = false

func to_death_scene(): 
	get_tree().paused = false
	get_tree().change_scene_to_packed(death_menu_screen)
