extends CharacterBody2D

@export var speed := 400.0
@export var joystick: TouchJoystick


func _physics_process(_delta: float) -> void:
	velocity = joystick.direction * speed
	move_and_slide()
	# Keep the 64x64 player on screen.
	var half_size := Vector2(32, 32)
	position = position.clamp(half_size, get_viewport_rect().size - half_size)
