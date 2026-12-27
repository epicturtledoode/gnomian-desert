extends State
class_name GnomeChase

@export var gnome: CharacterBody2D
var move_speed: int = 40
var player: CharacterBody2D

func Enter():
	player = get_tree().get_first_node_in_group("Player")

func Update(delta: float) -> void:
	pass
	
func PhysicsUpdate(delta: float) -> void:
	var direction = player.global_position - gnome.global_position
	
	if direction.length() > 25:
		gnome.velocity = direction.normalized() * move_speed
	else:
		gnome.velocity = Vector2()
		Transitioned.emit(self,"attack")
