class_name ErrorDetectionSystem
extends System

func query() -> QueryBuilder:
	return q.with_group(["player"])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	if len(entities) > 1:
		print.call_deferred("TOO MANY PLAYER ENTITIES")
