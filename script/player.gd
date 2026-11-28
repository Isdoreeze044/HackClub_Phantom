extends CharacterBody2D

@export var rotation_speed = 90
const jump_velocity = -450

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		$Sprite2D.rotation_degrees += rotation_speed * delta
	
	if is_on_floor():
		$Sprite2D.rotation_degrees += 5

	
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity 
	
	move_and_slide()
	
