class_name ObjectPool extends Node

@export var objects: Array[CatchableObject]

var available_objects: Array[CatchableObject] = []

func _ready() -> void:
	available_objects = objects.duplicate()

func get_object() -> CatchableObject:
	if available_objects.is_empty():
		return null
	
	return available_objects.pop_back()

func return_object(object: CatchableObject) -> void:
	object.hide()
	available_objects.append(object)
