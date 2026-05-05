extends Node2D

@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var player := get_parent()
@onready var rope: Line2D = $Rope

##How long is the grapple hook at rest?
@export var rest_length : float = 10.0
##How hard does it pull the player?
@export var stiffness = 10.0
##How much does the player bob? (lower = more)
@export var damping = 2.0


var launched = false
var target : Vector2

func _ready() -> void:
	#launched = true
	#launched = false
	pass

func _process(delta: float) -> void:
	ray_cast_2d.look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("grapple"):
		launch()
	if Input.is_action_just_released("grapple"):
		retract()
	
	if launched:
		handle_grapple(delta)

func launch():
	if ray_cast_2d.is_colliding():
		launched = true
		target = ray_cast_2d.get_collision_point()
		rope.show()

func retract():
	launched = false
	rope.hide()

func handle_grapple(delta):
	var target_direction = player.global_position.direction_to(target)
	var target_distance = player.global_position.distance_to(target)
	
	var displacement = target_distance - rest_length
	
	var force = Vector2.ZERO
	
	if displacement > 0:
		var spring_force_magnitude = stiffness * displacement
		var spring_force = target_direction * spring_force_magnitude
		var velocity_dot = player.velocity.dot(target_direction)
		var damping = -damping * velocity_dot * target_direction
		force = spring_force + damping 
		
	player.velocity += force * delta
	update_rope()

func update_rope():
	rope.set_point_position(1, to_local(target))
