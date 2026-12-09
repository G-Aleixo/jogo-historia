class_name S_PlayerMovement
extends System

func query() -> QueryBuilder:
	return q.with_all([C_Transform])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	#print("hi!")
	var direction = Input.get_vector("left", "right", "up", "down")
	for entity in entities:
		var velocity_comp = entity.get_component(C_Velocity) as C_Velocity
		
		velocity_comp.velocity = direction * entity.get_component(C_Input).speed * delta
