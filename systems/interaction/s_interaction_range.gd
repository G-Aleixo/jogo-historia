class_name InteractionRangeSystem
extends System


func query() -> QueryBuilder:
	return q.with_all([C_Interaction, C_Transform])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	for entity in entities:
		validate_selected(entity)
		highlight_hovered(entity)

func validate_selected(player: Player):
	var interaction: C_Interaction = player.get_component(C_Interaction) as C_Interaction
	
	if interaction.selected_entity != null:
		var interactible = interaction.selected_entity.get_component(C_Interactible) as C_Interactible
		if distance_squared(player, interaction.selected_entity) > pow(interactible.interaction_range, 2):
			interaction.selected_entity = null

func highlight_hovered(player: Player):
	var interaction: C_Interaction = player.get_component(C_Interaction) as C_Interaction
	
	var hovered = interaction.hovered_entity
	if hovered == null:
		return
	
	var hovered_transform = hovered.get_component(C_Transform) as C_Transform
	if hovered_transform == null:
		return
	
	var hovered_interactible = hovered.get_component(C_Interactible) as C_Interactible
	if hovered_interactible == null:
		return
	
	var distance = distance_squared(player, hovered)
	
	var in_range = distance <= pow(hovered_interactible.interaction_range, 2)
	
	var hovered_highlight = hovered.get_component(C_Highlight)
	if hovered_highlight == null:
		return
	hovered_highlight.highlighted = in_range

func distance_squared(player: Player, entity: Entity):
	return player.get_component(C_Transform).transform.origin.distance_squared_to(
		entity.get_component(C_Transform).transform.origin
	)
