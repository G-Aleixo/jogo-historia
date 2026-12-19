class_name CameraFollowSystem
extends System

# generic camera, no components needed
@export var camera: Camera2D

func query() -> QueryBuilder:
	return q.with_all([C_CameraFollow, C_Transform])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	assert(entities.size() == 1, "Amount of C_CameraFollow components is not 1")
	
	var transform_comp = entities[0].get_component(C_Transform) as C_Transform
	
	camera.global_position = transform_comp.transform.origin
