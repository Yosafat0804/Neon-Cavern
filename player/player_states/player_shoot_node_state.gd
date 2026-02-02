@abstract
class_name PlayerShootNodeState
extends NodeState

var bullet = preload("res://player/bullet.tscn")
@export var character_body_2d : CharacterBody2D
@export var animated_sprite_2d : AnimatedSprite2D
@export var muzzle : Marker2D
@export var hold_gun_time : float = 0.0
var muzzle_position : Vector2

var should_shoot: bool

func process_gun() -> void:
	update_gun_muzzle_position()
	
	if GameInputEvents.shoot_input() or should_shoot:
		gun_shooting()

func enter():
	should_shoot = should_shoot_initially()
	muzzle.position = get_muzzle_initial_position()
	muzzle_position = muzzle.position
	if hold_gun_time > 0.0:
		get_tree().create_timer(hold_gun_time).timeout.connect(on_hold_gun_timout)
	animated_sprite_2d.play("shoot_" + get_shoot_anim_base_name())

func on_hold_gun_timout():
	transition.emit("Idle")

func update_gun_muzzle_position():
	var dir: float = get_shoot_direction()
	if dir > 0.0:
		muzzle.position.x = muzzle_position.x
	elif dir < 0.0:
		muzzle.position.x = -muzzle_position.x

func gun_shooting() -> void:
	# SOUND: Play shoot sound
	should_shoot = false
	SoundManager.play_shoot()
	
	var direction : float = get_shoot_direction()
	var bullet_instance = bullet.instantiate() as Node2D
	bullet_instance.direction = direction
	bullet_instance.move_x_direction = shoot_in_x_direction()
	bullet_instance.global_position = muzzle.global_position
	get_parent().add_child(bullet_instance)

@abstract
func get_muzzle_initial_position() -> Vector2

@abstract 
func get_shoot_anim_base_name() -> String

func get_shoot_direction() -> float:
	return -1.0 if animated_sprite_2d.flip_h else 1.0

func shoot_in_x_direction() -> bool:
	return true

func should_shoot_initially() -> bool:
	return true
