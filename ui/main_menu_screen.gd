extends CanvasLayer

var settings_menu_screen = preload("res://ui/settings_menu_screen.tscn")

@onready var play_button = $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/PlayButton
@onready var settings_button = $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/SettingsButton
@onready var exit_button = $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/ExitButton

func _ready() -> void:
	MusicManager.play_main_menu_music()
	
	# Start animasi untuk setiap button
	animate_button(play_button, 0.0)
	animate_button(settings_button, 0.2)  # Delay sedikit
	animate_button(exit_button, 0.4)      # Delay lebih lama

func animate_button(button: Button, delay: float) -> void:
	if not button:
		return
	
	# Set pivot ke tengah button supaya animasi dari pusat
	button.pivot_offset = button.size / 2
	
	# Tunggu delay dulu
	await get_tree().create_timer(delay).timeout
	
	# Buat tween untuk animasi floating
	var tween = create_tween()
	tween.set_loops()
	tween.set_parallel(false)
	
	# Animasi scale membesar-kecil (breathing effect)
	tween.tween_property(button, "scale", Vector2(1.05, 1.05), 1.2)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	tween.tween_property(button, "scale", Vector2(0.98, 0.98), 1.2)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	# Animasi rotation sedikit (goyang kiri-kanan)
	var rotate_tween = create_tween()
	rotate_tween.set_loops()
	rotate_tween.tween_property(button, "rotation", deg_to_rad(1.5), 1.8)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	rotate_tween.tween_property(button, "rotation", deg_to_rad(-1.5), 1.8)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	# Tambahkan animasi hover
	button.mouse_entered.connect(func(): on_button_hover(button, true))
	button.mouse_exited.connect(func(): on_button_hover(button, false))

func on_button_hover(button: Button, is_hovering: bool) -> void:
	var tween = create_tween()
	tween.set_parallel(true)
	
	if is_hovering:
		# Saat hover: lebih besar dan sedikit rotate
		tween.tween_property(button, "scale", Vector2(1.15, 1.15), 0.2)\
			.set_trans(Tween.TRANS_BACK)\
			.set_ease(Tween.EASE_OUT)
		
		tween.tween_property(button, "rotation", deg_to_rad(2), 0.2)\
			.set_trans(Tween.TRANS_BACK)\
			.set_ease(Tween.EASE_OUT)
	else:
		# Saat tidak hover: kembali normal
		tween.tween_property(button, "scale", Vector2(1.0, 1.0), 0.2)\
			.set_trans(Tween.TRANS_BACK)\
			.set_ease(Tween.EASE_OUT)
		
		tween.tween_property(button, "rotation", 0.0, 0.2)\
			.set_trans(Tween.TRANS_BACK)\
			.set_ease(Tween.EASE_OUT)

func _on_play_button_pressed():
	# Animasi button sebelum pindah scene
	var tween = create_tween()
	tween.tween_property(play_button, "scale", Vector2(1.3, 1.3), 0.1)
	tween.tween_property(play_button, "scale", Vector2(0.0, 0.0), 0.2)
	await tween.finished
	
	GameManager.start_game()
	queue_free()

func _on_exit_button_pressed():
	# Animasi button sebelum exit
	var tween = create_tween()
	tween.tween_property(exit_button, "modulate:a", 0.0, 0.3)
	await tween.finished
	
	GameManager.exit_game()

func _on_settings_button_pressed():
	# Animasi button sebelum buka settings
	var tween = create_tween()
	tween.tween_property(settings_button, "rotation", deg_to_rad(360), 0.5)\
		.set_trans(Tween.TRANS_BACK)
	
	var settings_menu_screen_instance = settings_menu_screen.instantiate()
	get_tree().get_root().add_child(settings_menu_screen_instance)
