class_name InteractionSelectionSystem
extends System

func query() -> QueryBuilder:
	return q.with_all([C_Interaction, C_Transform])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	if not Input.is_action_just_pressed("select"):
		return
	for entity in entities:
		var interaction = entity.get_component(C_Interaction) as C_Interaction
		
		var target = interaction.hovered_entity
		
		if target == null:
			continue
		
		var distance = distance_squared(entity, target)
		
		var in_range = distance <= pow(target.get_component(C_Interactible).interaction_range, 2)
		if not in_range:
			interaction.selected_entity = null
			continue
		
		interaction.selected_entity = target
		print("selected ", target)



func distance_squared(player: Player, entity: Entity):
	return player.get_component(C_Transform).transform.origin.distance_squared_to(
		entity.get_component(C_Transform).transform.origin
	)
