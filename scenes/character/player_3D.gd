extends CharacterBody3D

class_name player3d
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const ACCELERATION = 4.0
var rotation_speed := 12.0
var last_direction : Vector3 = Vector3.ZERO
#@onready var particles : CPUParticles3D = $CPUParticles3D
@export var camera : Node3D
@export var character_mesh : Node3D
@export var animation_player : AnimationPlayer
@export var animator : AnimationPlayer
#maquina de estado
class base_state:
	var previous_states : Array[base_state]
	var animation : String
	func on_state_entered():
		return
	func on_state_exit():
		return
	func state_process():
		return
	func manage_input():
		return

class idle_state extends base_state:
	func on_state_entered():
		pass

func _physics_process(delta: float) -> void:
	#print(position)
	movement(delta)

func movement(delta : float) -> void:
	# Add the gravity.
	if !is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	#para que el movimiento sea relativo a la camara hay que usar el transform de la cámara, el global_basis
	var direction := (camera.global_basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		#animation_player.play("sprint")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		#animation_player.play("idle")

	move_and_slide()
	if direction.length() > 0.2:
		last_direction = direction
		#hay que asignar a la y 0 porque si no influe en los calculos del angulo
		last_direction.y = 0
		
	var target_angle := Vector3.BACK.signed_angle_to(last_direction,Vector3.UP)
	character_mesh.global_rotation.y = lerp_angle(character_mesh.rotation.y,target_angle, rotation_speed * delta)

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		animation_player.play("jump")
	elif velocity.y < -0.1 and !is_on_floor():
		animation_player.play("fall")
	elif Input.get_vector("move_left", "move_right", "move_up", "move_down") and is_on_floor() :
		animation_player.play("sprint")
	elif is_on_floor():
		animation_player.play("idle")

func state_manager() -> void:
	pass

func play_animation_and_wait(animation : String) -> void:
	animator.play(animation)
	await animator.animation_finished
