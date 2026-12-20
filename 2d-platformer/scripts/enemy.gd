extends CharacterBody2D

@export var speed = 30.0
var direction = 1

@onready var ledge_check = $LedgeCheck

func _ready():
	$HitBox.body_entered.connect(_on_hitbox_body_entered)
	ledge_check.position.x = 10 * direction

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = direction * speed
	move_and_slide()

	if is_on_wall() or (is_on_floor() and not ledge_check.is_colliding()):
		direction *= -1
		ledge_check.position.x = 10 * direction

func _on_hitbox_body_entered(body):
	if body is CharacterBody2D:
		get_tree().current_scene.lose()
