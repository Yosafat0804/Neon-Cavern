extends PlayerShootNodeState

func get_muzzle_initial_position() -> Vector2:
	return Vector2(18, -26)

func get_shoot_anim_base_name() -> String:
	return "stand"

func on_physics_process(_delta: float):
	process_gun()
	
	var direction : float = GameInputEvents.movement_input()
	
	if direction and character_body_2d.is_on_floor():
		transition.emit("Run")
	
	if GameInputEvents.jump_input():
		transition.emit("Jump")

func enter():
	super.enter()

func exit():
	animated_sprite_2d.stop()
