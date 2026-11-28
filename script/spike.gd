extends Area2D

const speed = 600

func _process(delta: float) -> void:
	position.x -= speed * delta
	
	
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("you died")
