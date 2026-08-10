extends Node3D

@export var key_object : key3d
# Called when the node enters the scene tree for the first time.
@onready var door := $door
@onready var collision := $StaticBody3D
@onready var area3d := $Area3D
var state_component : InteractableObject
signal finish_condition

func _ready() -> void:
	name = "door"
	state_component = InteractableObject.new(name,_on_interacted_object)
	area3d.monitoring = false
	if key_object != null:
		key_object.picked_up.connect(open_door)

func open_door():
	door.hide()
	collision.call_deferred("queue_free")
	area3d.monitoring = true

func _on_interacted_object():
	finish_condition.emit()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is player3d :
		state_component.on_object_interacted()
