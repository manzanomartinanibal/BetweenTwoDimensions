extends Node3D

class_name key3d

signal picked_up
var state_component : InteractableObject

func _ready() -> void:
	name = "key"
	state_component = InteractableObject.new(name,_on_interacted_object)

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is player3d:
		state_component.on_object_interacted()

func _physics_process(delta: float) -> void:
	rotation.y += 1 * delta

func _on_interacted_object():
	picked_up.emit()
	self.queue_free()
