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
		
		#TODO: make this part
		print("somehow run the interaction function now :(")
