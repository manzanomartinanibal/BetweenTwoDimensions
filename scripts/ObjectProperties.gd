extends Node

var _object_properties  : Dictionary = {}
signal object_properties_changed(id : String, data : Dictionary)

#Set the virtual state of the object in the dictionary
#to set the object, first assing the id and then set the dictionary data
func set_state(id : String, data : Dictionary) -> void:
	#If the object doesnt have an state, its created
	if !_object_properties.has(id):
		_object_properties[id] = {}
	#Change only the necessary in the current level data dictionary
	for property in data:
		_object_properties[id][property] = data[property]
	#Send the signal to update other object visuals
	object_properties_changed.emit(id,_object_properties[id])

#Gives back the object state to synchronize
func get_state(id : String) -> Dictionary:
	return _object_properties.get(id, {})

func reset_state() -> void:
	_object_properties.clear()
