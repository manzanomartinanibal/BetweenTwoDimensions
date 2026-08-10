extends CharacterBody2D

class_name player2d
const SPEED = 500.0
const JUMP_VELOCITY = -550.0
@export var animator : AnimationPlayer
@onready var animation_sprite := $AnimatedSprite2D
@onready var shape = $CollisionShape2D.shape
func _ready() -> void:
	animation_sprite.play("idle")
	
func _physics_process(delta: float) -> void:
	#print(position)
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animation_sprite.play("jump")

	elif is_on_floor():
		match direction:
			-1.0:
				animation_sprite.flip_h = true
				animation_sprite.play("run")
			0.0:
				animation_sprite.play("idle")
			1.0:
				animation_sprite.flip_h = false
				animation_sprite.play("run")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()

func play_animation_and_wait(animation : String) -> void:
	animator.play(animation)
	await animator.animation_finished
