# end_screen.gd
extends CanvasLayer

@export var wait_time: float = 5.0  # Waktu tunggu sebelum pindah scene
@export var next_scene: String = "res://ui/main_menu_screen.tscn"  # Scene tujuan

@onready var timer_label = $Label3 # Optional
@onready var congratulations_label = $Label
@onready var continue_button = $MarginContainer/VBoxContainer/ContinueButton  # Optional

var time_left: float = 0.0

func _ready() -> void:

	
	# Initialize time
	time_left = wait_time
	
	# Connect button jika ada
	if continue_button:
		continue_button.pressed.connect(_on_continue_button_pressed)
	
	# Start countdown
	start_countdown()

func start_countdown() -> void:
	while time_left > 0:
		if timer_label:
			timer_label.text = "Kembali ke main menu dalam %.0f..." % ceil(time_left)
		
		await get_tree().create_timer(1.0).timeout
		time_left -= 1
	
	# Pindah ke scene berikutnya
	go_to_next_scene()

func go_to_next_scene() -> void:
	get_tree().change_scene_to_file(next_scene)

# Optional: Tombol untuk skip countdown
func _on_continue_button_pressed() -> void:
	go_to_next_scene()
