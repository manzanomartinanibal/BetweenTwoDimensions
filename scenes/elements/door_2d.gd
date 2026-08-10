extends Node2D

@export var key_object : key_2d
@onready var area2d := $Area2D
@onready var door_sprites : Array[Node2D] = [$Doorclosed,$DoorOpen]
var state_component : InteractableObject
signal finish_condition

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "door"
	state_component = InteractableObject.new(name,_on_interacted_object)
	area2d.monitoring = false
	if key_object != null:
		key_object.picked_up.connect(open_door)

func open_door():
	door_sprites[0].hide()
	door_sprites[1].show()
	area2d.monitoring = true

func _on_interacted_object():
	open_door()
	finish_condition.emit()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is player2d : 
		state_component.on_object_interacted()
