extends Control

@export var labels : Array[Label]
var input_actions : Array[String] = ["rotate_camera_right","rotate_camera_left","switch_dimension" \
,"move_left","move_right","jump","jump","move_right","move_left","move_up","move_down"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(labels.size()):
		var input_event_key = InputMap.action_get_events(input_actions[i])[0]
		labels[i].text = OS.get_keycode_string(input_event_key.physical_keycode)
