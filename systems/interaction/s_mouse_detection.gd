class_name MouseDetectionSystem
extends System

const INTERACTION_LAYER = 2

func query() -> QueryBuilder:
	return q.with_all([C_Interaction])

func process(entities: Array[Entity], components: Array, delta: float) -> void:
	for entity in entities:
		var interaction: C_Interaction = entity.get_component(C_Interaction) as C_Interaction
		
		var player_node := entity.get_node("CharacterBody2D") as Node2D
		var space_state = player_node.get_world_2d().direct_space_state
		
		# query for interaction collision
		var point_query = PhysicsPointQueryParameters2D.new()
		point_query.position = player_node.get_global_mouse_position()
		point_query.collision_mask = INTERACTION_LAYER
		point_query.collide_with_areas = true
		point_query.collide_with_bodies = false
		
		var results = space_state.intersect_point(point_query, 16)
		
		var hovered: Entity = null
		var closest_distance := INF
		for result in results:
			var area = result.collider as Area2D
			if area == null:
				continue
			
			# the are MUST be a direct child of the entity
			var target := area.get_parent() as Entity
			if target == null:
				continue
			
			var interactible = target.get_component(C_Interactible) as C_Interactible
			if interactible == null or not interactible.enabled:
				continue
			
			var distance = player_node.global_position.distance_squared_to(area.global_position)
			
			if distance < closest_distance:
				closest_distance = distance
				hovered = target
		interaction.hovered_entity = hovered
		print(hovered)
