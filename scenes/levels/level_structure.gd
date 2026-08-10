extends Node

#los exports son de debugging
@export var level3d_scene : PackedScene
@export var level2dArray : Array[PackedScene]
@export var animation_player : AnimationPlayer
@export var next_level : String
@export var tutorial_manager : Node
var level3d_node : level3d
var level2d_node : level2d
var is3d : bool = true
var level_direction : int

var level_player_position
var player_position3d : Vector3
var player_position2d : Vector2 = Vector2(0,0)

var transition_possible : bool = true

@export var level_data : Array

func _ready() -> void:
	#setup the level
	ObjectProperties.reset_state()
	level3d_node = level3d_scene.instantiate()
	add_child(level3d_node)
	level3d_node.switch2d.connect(transition_manager)
	level3d_node.finish_element.finish_condition.connect(_go_to_next_level)

func transfer_dimension_2d() -> void:
	#called when in 3d to go to the 2d perspective, level_direction is setup before this is called
	level3d_node.set_process_mode(Node.PROCESS_MODE_DISABLED)
	is3d = false
	#setup the 2d level
	level2d_node = level2dArray[level_direction].instantiate()
	level2d_node.switch3d.connect(transition_manager)
	if level2d_node.finish_element != null:
		level2d_node.finish_element.finish_condition.connect(_go_to_next_level)
	level2d_node.direction = level_direction
	#setup the 2d player position
	player_position2d.y = -level_player_position.y
	player_position3d = level_player_position * 100
	match level_direction:
		0:
			player_position2d.x = level_player_position.x
		1:
			player_position2d.x = -level_player_position.z
		2:
			player_position2d.x = -level_player_position.x
		3:
			player_position2d.x = level_player_position.z
	#scale the player position relative to 3d
	level2d_node.player.position = player_position2d * 100
	level2d_node.leveldata = level_data
	add_child(level2d_node)
	#wait for physics so we can calculate if collides with terrain
	await get_tree().physics_frame
	#Collision checker for when the player gets stuck on solid terrain
	if checkforcollision(level2d_node.player):
		level2d_node.set_process_mode(Node.PROCESS_MODE_DISABLED)
		level_player_position = level2d_node.player.global_position
		transition_possible = false
	level3d_node.hide()

func transfer_dimension_3d() -> void:
	#called when in 2d to go to the 3d perspective
	is3d = true
	player_position3d.y = -level_player_position.y
	match level_direction:
		0:
			player_position3d.x = level_player_position.x
		1:
			player_position3d.z = -level_player_position.x
		2:
			player_position3d.x = -level_player_position.x
		3:
			player_position3d.z = level_player_position.x
	level3d_node.player.global_position = player_position3d / 100
	level3d_node.show()
	level3d_node.set_process_mode(Node.PROCESS_MODE_PAUSABLE)
	if level2d_node != null:
		level2d_node.queue_free()

#This function manages everything related to the transition between levels
#direction argument is being sent by the signal of the 3d level
func transition_manager(direction,player_position) -> void:
	if !animation_player.is_playing():
		level_direction = direction
		level_player_position = player_position
		await play_animation_and_wait("transition_animation_start")
		if is3d :
			transfer_dimension_2d()
		else:
			transfer_dimension_3d()
		await play_animation_and_wait("transition_animation_end")
		if !is3d:
			if !transition_possible:
				level2d_node.player.set_physics_process(false)
				level2d_node.player.set_process_mode(Node.PROCESS_MODE_PAUSABLE)
				await level2d_node.player.play_animation_and_wait("wrong_transition")
				await play_animation_and_wait("transition_animation_start_backwards")
				transfer_dimension_3d()
				await play_animation_and_wait("transition_animation_end_backwards")
				transition_possible = true
		
func play_animation_and_wait( animation : String ) -> void:
	animation_player.play(animation)
	await animation_player.animation_finished

func checkforcollision(player : player2d) -> bool:
	var overlap_query := PhysicsShapeQueryParameters2D.new()
	overlap_query.transform = player.global_transform
	overlap_query.collision_mask = 0b00000000_00000000_00000000_00000100
	overlap_query.shape = player.shape
	var overlaps = player.get_world_2d().direct_space_state.intersect_shape(overlap_query)
	return overlaps.size() != 0

func _go_to_next_level():
	if is3d:
		level3d_node.player.set_physics_process(false)
		level3d_node.player.set_process_mode(Node.PROCESS_MODE_PAUSABLE)
		await level3d_node.player.play_animation_and_wait("victory")
	else:
		level2d_node.player.set_physics_process(false)
		level2d_node.player.set_process_mode(Node.PROCESS_MODE_PAUSABLE)
		await level2d_node.player.play_animation_and_wait("victory")
	SceneLoader.load_scene(next_level)


func _on_tutorial_button_button_down() -> void:
	tutorial_manager.open_tutorials()
