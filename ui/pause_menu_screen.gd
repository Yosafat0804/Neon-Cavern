extends CanvasLayer

func _on_continue_button_pressed():
	GameManager.continue_game()
	queue_free()

func _on_main_menu_button_pressed():
	GameManager.return_to_main_menu()  # Changed from main_menu() to return_to_main_menu()
	queue_free()
