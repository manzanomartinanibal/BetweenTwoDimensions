extends Node3D
class_name level3d

@onready var camera := $CameraRoot
@onready var player := $player3D
signal switch2d

var leveldata : Array

@export var finish_element : Node

func _unhandled_input(event: InputEvent) -> void:
	if !camera.rotating:
		if event.is_action_pressed("switch_dimension"):
			switch2d.emit(camera.current_direction.actual_direction, player.global_position)
