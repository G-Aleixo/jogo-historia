class_name InteractiblePrintSystem
extends System

func query() -> QueryBuilder:
	return q.with_all([C_InteractiblePrint])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	for event in EventBus.get_events():
		if event is InteractionRequested:
			event = event as InteractionRequested
			if entities.has(event.target):
				var print_comp = event.target.get_component(C_InteractiblePrint) as C_InteractiblePrint
				
				print(print_comp.to_print)
