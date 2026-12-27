extends State
class_name GnomeAttack

@export var gnome: CharacterBody2D
var player: CharacterBody2D

func Enter():
	player = get_tree().get_first_node_in_group("Player")

func Update(delta: float) -> void:
	$AnimatedSprite2D.play("attack")
	
func PhysicsUpdate(delta: float) -> void:
	var direction = player.global_position - gnome.global_position
	
	if direction.length() > 30:
		Transitioned.emit(self,"Chase")
