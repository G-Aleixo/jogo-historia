class_name PlayerMovementSystem
extends System

func query() -> QueryBuilder:
	return q.with_all([C_Input, C_Transform])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	for entity in entities:
		var velocity_comp = entity.get_component(C_Velocity) as C_Velocity
		
		velocity_comp.velocity = direction * entity.get_component(C_Input).speed
