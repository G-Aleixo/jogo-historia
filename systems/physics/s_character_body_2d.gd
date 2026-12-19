class_name CharacterBody2DSystem
extends System

func query() -> QueryBuilder:
	return q.with_all([C_Transform, C_Velocity])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	for entity in entities:
		var velocity_comp: C_Velocity = entity.get_component(C_Velocity)
		var transform_comp: C_Transform = entity.get_component(C_Transform)
		
		var character_body := entity.get_node("CharacterBody2D") as CharacterBody2D
		character_body.velocity = velocity_comp.velocity
		# seems kinda sus, might break something
		# this way you need to alter the transform comp instead of CharacterBody2D
		character_body.transform = transform_comp.transform
		
		character_body.move_and_slide()
		
		transform_comp.transform = character_body.global_transform
