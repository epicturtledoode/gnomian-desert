extends CharacterBody2D
class_name gnomeEnemy

func _ready() -> void:
	$AnimatedSprite2D.global_rotation = 0
	
func _process(delta: float) -> void:
	move_and_slide()
	
	if velocity.length() > 0:
		$AnimatedSprite2D.play("run")
		$AnimationPlayer.play("waddle")
	
	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
	else:
		$AnimatedSprite2D.flip_h = true
