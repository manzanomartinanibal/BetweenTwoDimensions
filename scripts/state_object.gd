extends RefCounted
class_name InteractableObject

var object_id : String = ""
var on_interacted : Callable

#Create the state object component
func _init(id : String, callback : Callable) -> void:
	#Connected if the node changes state if its already innitialized
	object_id = id
	on_interacted = callback
	#we connect the signal to the method that updates other objects
	ObjectProperties.object_properties_changed.connect(_on_state_changed)
	check_properties(ObjectProperties.get_state(object_id))

#Updates the object if it's already initialized
func _on_state_changed(id : String, data : Dictionary) -> void:
	if id == object_id :
		check_properties(data)

func on_object_interacted() -> void:
	ObjectProperties.set_state(object_id,{"interacted" : true})

func check_properties(data : Dictionary):
	print_debug(data)
	if data.get("interacted",false):
		on_interacted.call()
