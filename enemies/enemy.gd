extends CharacterBody2D

@export var health_amount : float = 5.0
@export var damage_amount : int = 1.0

@export var hurtbox: Area2D
@export var death_effect: PackedScene


func _ready() -> void:
	assert(is_instance_valid(hurtbox), "Hurtbox must be assigned!")
	hurtbox.area_entered.connect(_on_hurtbox_area_entered)

func _on_hurtbox_area_entered(area : Area2D):
	print("Hurtbox area entered")
	if area.get_parent().has_method("get_damage_amount"):
		var node: Node = area.get_parent() #as Node ('as Node' is redundant)
		health_amount -= node.damage_amount
		print("Health amount: ", health_amount)
		
		if health_amount <= 0:
			var enemy_death_effect_instance = death_effect.instantiate() as Node2D
			enemy_death_effect_instance.global_position = global_position
			get_parent().add_child(enemy_death_effect_instance)
			queue_free()
