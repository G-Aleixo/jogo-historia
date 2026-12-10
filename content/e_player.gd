@tool
class_name  Player
extends Entity

@onready var character_body := $CharacterBody2D

func on_ready() -> void:
	if has_component(C_Transform):
		var transform_comp: C_Transform = get_component(C_Transform)
		transform_comp.transform = character_body.global_transform
	
	if has_component(C_Velocity):
		var velocity_comp: C_Velocity = get_component(C_Velocity)
		velocity_comp.velocity = character_body.velocity
	
	add_to_group("player")
