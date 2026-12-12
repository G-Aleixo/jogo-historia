class_name InteractionRequested
extends RefCounted

var user: Entity
var target: Entity

func _init(p_user: Entity, p_target: Entity):
	user = p_user
	target = p_target
