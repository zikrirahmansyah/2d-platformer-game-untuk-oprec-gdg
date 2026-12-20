extends CharacterBody2D


const SPEED = 100
const JUMP_VELOCITY = -250.0

@onready var sprite = $AnimatedSprite2D
@onready var jump_sound = $JumpSound


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, 20)
		sprite.flip_h = direction > 0
	else:
		velocity.x = move_toward(velocity.x, 0, 20)

	if not is_on_floor():
		sprite.play("jump")
	elif direction:
		sprite.play("walk")
	else:
		sprite.play("idle")

	move_and_slide()
