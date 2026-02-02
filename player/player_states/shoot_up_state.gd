extends PlayerShootNodeState

func get_muzzle_initial_position() -> Vector2:
	return Vector2(4, -42)

func get_shoot_anim_base_name() -> String:
	return "up"

func get_shoot_direction() -> float:
	return -1.0

func shoot_in_x_direction() -> bool:
	return false

func on_physics_process(_delta : float):
	process_gun()
	
	var direction: float = GameInputEvents.movement_input()
	
	if direction and character_body_2d.is_on_floor():
		transition.emit("Run")
	
	if GameInputEvents.jump_input():
		transition.emit("Jump")

func enter():
	super.enter()

func exit():
	animated_sprite_2d.stop()
