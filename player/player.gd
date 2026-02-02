extends CharacterBody2D

signal died

var bullet = preload("res://player/bullet.tscn")
var player_death_effect = preload(
	"res://player/player_death_effect/player_death_effect.tscn"
)

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var muzzle: Marker2D = $Muzzle

var is_dead := false

func player_death() -> void:
	if is_dead:
		return
	is_dead = true
	
	# SOUND: Play death sound
	SoundManager.play_death()
	
	# EFFECT: Heavy camera shake
	CameraShake.shake_heavy(0.6)
	
	# EFFECT: Slow motion effect
	Engine.time_scale = 0.3
	await get_tree().create_timer(0.2).timeout
	Engine.time_scale = 1.0
	
	# Spawn death effect
	var death_effect := player_death_effect.instantiate() as Node2D
	death_effect.global_position = global_position
	get_parent().add_child(death_effect)
	
	# Notify listeners
	died.emit()
	queue_free()

func _on_hurtbox_body_entered(body: Node2D) -> void:
	if is_dead:
		return
	if not body.is_in_group("Enemy"):
		return
	
	# EFFECT: Medium camera shake saat kena hit
	CameraShake.shake_medium(0.25)
	
	# EFFECT: Hit freeze frame
	Engine.time_scale = 0.0
	await get_tree().create_timer(0.05, true, false, true).timeout
	Engine.time_scale = 1.0
	
	# Visual hit feedback (flash white)
	var tween := get_tree().create_tween()
	tween.tween_property(
		animated_sprite_2d,
		"material:shader_parameter/enabled",
		true,
		0
	)
	tween.tween_property(
		animated_sprite_2d,
		"material:shader_parameter/enabled",
		false,
		0.2
	)
	
	# EFFECT: Quick scale bounce
	var scale_tween := get_tree().create_tween()
	scale_tween.tween_property(self, "scale", Vector2(1.2, 0.8), 0.1)
	scale_tween.tween_property(self, "scale", Vector2.ONE, 0.1)
	
	# Apply damage (sound dimainkan di HealthManager)
	HealthManager.decrease_health(body.damage_amount)
	
	# Die only when health reaches zero
	if HealthManager.current_health <= 0:
		player_death()

func shoot():
	# SOUND: Play shoot sound
	SoundManager.play_shoot()
	
	# EFFECT: Light camera shake saat tembak
	CameraShake.shake_light(0.1)
	
	# EFFECT: Recoil animation
	var recoil_tween := get_tree().create_tween()
	var recoil_direction = -1 if animated_sprite_2d.flip_h else 1
	recoil_tween.tween_property(self, "position:x", position.x - (recoil_direction * 3), 0.05)
	recoil_tween.tween_property(self, "position:x", position.x, 0.1)
	
	# Spawn bullet
	var bullet_instance = bullet.instantiate()
	bullet_instance.global_position = muzzle.global_position
	bullet_instance.rotation = rotation
	get_parent().add_child(bullet_instance)
