class_name GEventBus
extends Node

var events: Array[RefCounted] = []

func publish(event: RefCounted) -> void:
	events.append(event)

func get_events() -> Array[RefCounted]:
	return events

func clear() -> void:
	events.clear()
