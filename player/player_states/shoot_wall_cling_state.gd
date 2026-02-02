extends PlayerShootNodeState
@export var jump_x_vel: float = 600.0
var wall_cling_direction : Vector2

func get_muzzle_initial_position() -> Vector2:
	return Vector2(21, -26)

func get_shoot_anim_base_name() -> String:
	return "wall_cling"

func should_shoot_initially() -> bool:
	return false

func on_physics_process(_delta : float):
	character_body_2d.velocity.y = 0
	
	var direction : float = GameInputEvents.movement_input()
	
	if direction > 0 and wall_cling_direction == Vector2.ZERO:
		animated_sprite_2d.flip_h = true
		wall_cling_direction = Vector2.RIGHT
	
	if direction < 0 and wall_cling_direction == Vector2.ZERO:
		animated_sprite_2d.flip_h = false
		wall_cling_direction = Vector2.LEFT
	
	process_gun()
	
	character_body_2d.move_and_slide()
	
	if GameInputEvents.jump_input():
		character_body_2d.velocity.x = character_body_2d.get_wall_normal().x * jump_x_vel
		transition.emit("Jump")
	
	if GameInputEvents.fall_input():
		transition.emit("Fall")

func exit():
	wall_cling_direction = Vector2.ZERO
	animated_sprite_2d.stop()
