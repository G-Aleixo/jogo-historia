class_name ItemDefinition
extends Resource

@export var id: StringName
@export var display_name: String
@export_multiline var description: String
@export var icon: Texture2D

@export var max_stack: int = 1
# other variables for each item
# note that these are only definitions for the items themselves,
# not an actual item
# the definitions are passed by reference.
