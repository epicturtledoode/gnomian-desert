extends CharacterBody2D

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var fliptool: Node2D = $fliptool

const SPEED = 300.0

var health = 25
var can_move: bool = true

func _physics_process(delta: float) -> void:
	if !can_move:
		return
		
	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
		fliptool.scale.x = sign(velocity.x)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	var direction_y := Input.get_axis("move_up", "move_down")
	if direction_y:
		velocity.y = direction_y * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)


	move_and_slide()
	

func hit(amount: int) -> void:
	health = health - amount
	if health <= 0:
		die()
	
func die():
	pass
