# CameraShake.gd
# BY BIRA GM
extends Node

var camera: Camera2D
var shake_amount: float = 0.0
var shake_duration: float = 0.0
var shake_timer: float = 0.0
var original_offset: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	if shake_timer > 0:
		shake_timer -= delta
		
		# Random shake offset
		var shake_offset = Vector2(
			randf_range(-shake_amount, shake_amount),
			randf_range(-shake_amount, shake_amount)
		)
		
		if camera:
			camera.offset = original_offset + shake_offset
		
		# Reduce shake over time (damping)
		shake_amount = lerp(shake_amount, 0.0, delta * 5.0)
	else:
		# Reset camera position
		if camera:
			camera.offset = original_offset
		shake_amount = 0.0

# Register camera yang akan di-shake
func register_camera(cam: Camera2D) -> void:
	camera = cam
	if camera:
		original_offset = camera.offset

# Shake dengan intensitas berbeda
func shake_light(duration: float = 0.2) -> void:
	start_shake(5.0, duration)

func shake_medium(duration: float = 0.3) -> void:
	start_shake(12.0, duration)

func shake_heavy(duration: float = 0.5) -> void:
	start_shake(20.0, duration)

# Custom shake
func start_shake(amount: float, duration: float) -> void:
	shake_amount = amount
	shake_duration = duration
	shake_timer = duration
