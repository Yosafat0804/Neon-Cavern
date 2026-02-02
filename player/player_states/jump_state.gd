extends NodeState

@export var character_body_2d : CharacterBody2D
@export var animated_sprite_2d : AnimatedSprite2D

@export_category("Jump State")
@export var jump_height :  float = -450
@export var max_jump_horizontal_accel : int = 5000
@export var max_jump_horizontal_speed : int = 300
@export var max_jump_count : int = 1
@export var jump_gravity : int = 1000

@export_category("Wall Cling")
@export var cling_y_offset: float = 22.0

var current_jump_count : int
var coyote_jump : bool

func on_process(delta : float):
	pass


func on_physics_process(delta : float):
	
	character_body_2d.velocity.y += jump_gravity * delta
	
	if character_body_2d.is_on_floor():
		current_jump_count = 0
		character_body_2d.velocity.y = jump_height
		coyote_jump = false
		current_jump_count += 1
	
	if coyote_jump:
		character_body_2d.velocity.y = jump_height
		coyote_jump = false
		current_jump_count += 1
	
	# multiple jumps
	if !character_body_2d.is_on_floor() and GameInputEvents.jump_input() and current_jump_count != max_jump_count:
		character_body_2d.velocity.y = jump_height
		current_jump_count += 1
	
	var direction : float = GameInputEvents.movement_input()
	
	if !character_body_2d.is_on_floor():
		character_body_2d.velocity.x = move_toward(character_body_2d.velocity.x, 
				direction * max_jump_horizontal_speed,
				max_jump_horizontal_accel * delta)
		#character_body_2d.velocity.x = clamp(character_body_2d.velocity.x, -max_jump_horizontal_speed, max_jump_horizontal_speed)
		
	character_body_2d.move_and_slide()
	
	# transitioning states
	
	# idle state
	if character_body_2d.is_on_floor():
		transition.emit("Idle")
	
	# wall cling state
	if GameInputEvents.wall_cling_input() and character_body_2d.is_on_wall():
		for i in character_body_2d.get_slide_collision_count():
			var collision_data: KinematicCollision2D = character_body_2d.get_slide_collision(i)
			var tile_map_layer: TileMapLayer = collision_data.get_collider() as TileMapLayer
			if tile_map_layer:
				var collision_local_point: Vector2 = tile_map_layer.to_local(collision_data.get_position())
				var tile_coords: Vector2i = tile_map_layer.local_to_map(collision_local_point)
				var colliding_tile_data: TileData = tile_map_layer.get_cell_tile_data(tile_coords)
				if colliding_tile_data:
					if colliding_tile_data.has_custom_data("wall_c") and colliding_tile_data.get_custom_data("wall_c"):
						character_body_2d.global_position.y = tile_map_layer.to_global(tile_map_layer.map_to_local(tile_coords)).y + cling_y_offset
						transition.emit("ShootWallCling")
						break

func enter():
	coyote_jump = true
	animated_sprite_2d.play("jump")


func exit():
	coyote_jump = false
	animated_sprite_2d.stop()
