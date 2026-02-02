extends PlayerShootNodeState
@export_category("Run State")
@export var speed : int = 1000
@export var max_horizontal_speed: int = 300
const GRAVITY : int = 1000

var current_direction: float = 0.0

func get_muzzle_initial_position() -> Vector2:
	return Vector2(18, -26)

func get_shoot_anim_base_name() -> String:
	return "run"

func get_shoot_direction() -> float:
	return current_direction

func on_physics_process(delta : float):
	var direction : float = GameInputEvents.movement_input()
	
	current_direction = direction
	process_gun()
	
	if direction:
		character_body_2d.velocity.x += direction * speed
		character_body_2d.velocity.x = clamp(character_body_2d.velocity.x, -max_horizontal_speed, max_horizontal_speed)
	
	if direction != 0:
		animated_sprite_2d.flip_h = false if direction > 0 else true
	
	character_body_2d.velocity.y += GRAVITY * delta
	
	character_body_2d.move_and_slide()
	
	if !character_body_2d.is_on_floor():
		transition.emit("Fall")
	
	if direction == 0:
		transition.emit("Idle")
	
	if GameInputEvents.jump_input():
		transition.emit("jump")

func exit():
	animated_sprite_2d.stop()
