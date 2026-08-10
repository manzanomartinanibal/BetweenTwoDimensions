extends Node3D

#Comprobar si necesito mover esta funcion
var current_rotation : float 
var rotating : bool = false
enum {SOUTH,EAST,NORTH,WEST}
@onready var sound_player := $AudioStreamPlayer
@export var left_sound : AudioStreamOggVorbis
@export var right_sound : AudioStreamOggVorbis

var south : direction = direction.new(SOUTH)
var east : direction = direction.new(EAST)
var north : direction = direction.new(NORTH)
var west : direction = direction.new(WEST)

var current_direction : direction = south

class direction:
	var actual_direction : int
	var right_direction : direction
	var left_direction : direction
	
	func _init(direction_value) -> void:
		actual_direction = direction_value
	func asign_directions(left : direction, right : direction) -> void:
		left_direction = left
		right_direction = right

func setup_directions() -> void:
	south.asign_directions(west,east)
	east.asign_directions(south,north)
	north.asign_directions(east,west)
	west.asign_directions(north,south)
	
func _ready() -> void:
	setup_directions()

func _unhandled_input(event: InputEvent) -> void:
	if !rotating :
		if event.is_action_pressed("rotate_camera_left"):
			current_direction = current_direction.left_direction
			sound_player.stream = left_sound
			rotate_camera(-90.0)
			return
		if event.is_action_pressed("rotate_camera_right"):
			current_direction = current_direction.right_direction
			sound_player.stream = right_sound
			rotate_camera(90.0)
			return
		
func rotate_camera(angle : float) -> void:
	rotating = true
	var actual_rotation = rotation_degrees.y
	current_rotation = rotation_degrees.y + angle
	rotation_degrees.y = current_rotation
	var rotation_tween = create_tween()
	rotation_tween.tween_callback(play_moving_sound)
	rotation_tween.tween_property(self,"rotation_degrees:y",current_rotation, 0.4).from(actual_rotation).set_trans(Tween.TRANS_QUART)
	rotation_tween.tween_property(self,"rotating",false,0)
	rotation_tween.tween_callback(check_rotation_value)
	return

func check_rotation_value() -> void:
	if( current_rotation >= 360.0 or current_rotation <= -360.0):
			current_rotation = 0.0
			rotation_degrees.y = 0.0

func play_moving_sound() -> void:
	sound_player.pitch_scale = randf_range(0.8,1.2)
	sound_player.play()
