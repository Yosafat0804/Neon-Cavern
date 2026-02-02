extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		# SOUND: Play death sound
		SoundManager.play_death()
		
		print("you dead!")
		body.player_death()
