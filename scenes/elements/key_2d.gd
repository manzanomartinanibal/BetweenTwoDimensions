extends Node2D

class_name key_2d

var state_component : InteractableObject
signal picked_up

func _ready() -> void:
	name = "key"
	state_component = InteractableObject.new(name,_on_interacted_object)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is player2d and state_component != null:
		state_component.on_object_interacted()

func _on_interacted_object():
	picked_up.emit()
	self.queue_free()
