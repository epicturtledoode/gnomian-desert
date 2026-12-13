extends CharacterBody2D

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var fliptool: Node2D = $fliptool

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var health = 25
var can_move: bool = true

func _physics_process(delta: float) -> void:
	if !can_move:
		return
		
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
		fliptool.scale.x = sign(velocity.x)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	

func hit(amount: int) -> void:
	health = health - amount
	if health <= 0:
		die()
	
func die():
	pass
