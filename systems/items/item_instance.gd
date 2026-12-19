class_name ItemInstance
extends RefCounted

var instance_id: int
var definition: ItemDefinition
var quantity: int = 1

var custom_data: Dictionary = {}

func _init(
	p_id: int,
	p_definition: ItemDefinition,
	p_quantity: int = 1
) -> void:
	instance_id = p_id
	definition = p_definition
	quantity = p_quantity
