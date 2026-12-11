class_name InteractionSystem
extends System


func query() -> QueryBuilder:
	return q.with_all([C_Interaction])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	if not Input.is_action_just_pressed("interact"):
		return
	for entity in entities:
		var interaction = entity.get_component(C_Interaction) as C_Interaction
		var selected = interaction.selected_entity
		if selected == null:
			continue
		
		#TODO: make this less shit
		# another system should get this and run the appropriate action
		cmd.add_component(entity, C_InteractMarker.new())
