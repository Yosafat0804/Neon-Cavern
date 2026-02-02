extends PlayerShootNodeState

func get_muzzle_initial_position() -> Vector2:
	return Vector2(17, -14)

func get_shoot_anim_base_name() -> String:
	return "crouch"

func should_shoot_initially() -> bool:
	return false

func on_physics_process(_delta : float):
	process_gun()
	
	var direction : float = GameInputEvents.movement_input()
	
	if direction and character_body_2d.is_on_floor():
		transition.emit("Run")
	
	if GameInputEvents.jump_input():
		transition.emit("Jump")

func exit():
	animated_sprite_2d.stop()
