# SceneManager BY BIRA GM
extends Node

var scene_transition_screen = preload("res://ui/screen_transition/scene_transition_screen.tscn")
var current_scenes = "Level1" 

var scenes : Dictionary = { 
	"Level1": "res://levels/level_1.tscn",
	"Level2": "res://levels/level_2.tscn",
	"Level3": "res://levels/level_3.tscn",
	"End": "res://ui/end.tscn"  # Sesuaikan path end scene kamu
}

func transition_to_scene(level : String):
	var scene_path : String = scenes.get(level)
	
	if scene_path != null and scene_path != "":
		current_scenes = level  
		var scene_transition_screen_instance = scene_transition_screen.instantiate()
		get_tree().get_root().add_child(scene_transition_screen_instance)
		await get_tree().create_timer(1.0).timeout  # Durasi transisi
		get_tree().change_scene_to_file(scene_path)
		scene_transition_screen_instance.queue_free()

func set_current_scene(level_name: String):
	current_scenes = level_name
