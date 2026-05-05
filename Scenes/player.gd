extends CharacterBody2D

@onready var grappling_hook: Node2D = $GrapplingHook
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
const acceleration = 0.1
const deceleration = 0.1
var last_direction : float 

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and (is_on_floor() || grappling_hook.launched):
		velocity.y += JUMP_VELOCITY
		grappling_hook.retract()

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	last_direction = direction
	if direction:
		velocity.x = lerp(velocity.x, SPEED * direction, acceleration)
	else:
		velocity.x = lerp(velocity.x, 0.0, deceleration)
	
	#Flip sprite based on input direction
	#if direction > 0:
		#animated_sprite_2d.flip_h = false
	#if direction < 0:
		#animated_sprite_2d.flip_h = true

	move_and_slide()
	
	#Animations
