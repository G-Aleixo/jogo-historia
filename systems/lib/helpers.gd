class_name HelperLib
extends Node

static func get_player(world: World) -> Player:
	return world.query.with_group(["player"]).execute_one()
